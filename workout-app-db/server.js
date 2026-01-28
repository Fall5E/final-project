const express = require('express');
const sqlite3 = require('sqlite3').verbose();
const cors = require('cors');
const path = require('path');

const app = express();
const PORT = 3000;
const DEFAULT_USER_ID = 1;

// Helper utilities
function isDateKey(value) {
  return typeof value === 'string' && /^\d{4}-\d{2}-\d{2}$/.test(value);
}

function getLocalDateKey(date = new Date()) {
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, '0');
  const day = String(date.getDate()).padStart(2, '0');
  return `${year}-${month}-${day}`;
}

function parseUserId(value) {
  const id = Number(value);
  return Number.isInteger(id) && id > 0 ? id : null;
}

function normalizeDaysInput(value, fallback = 7, max = 28) {
  const parsed = Number(value);
  if (!Number.isFinite(parsed) || parsed <= 0) return fallback;
  return Math.min(Math.floor(parsed), max);
}

function getDateDaysAgo(daysAgo) {
  const target = new Date();
  target.setHours(0, 0, 0, 0);
  target.setDate(target.getDate() - daysAgo);
  return target;
}

function getHistoryCutoff(days) {
  const safeDays = Math.max(days, 1);
  return getLocalDateKey(getDateDaysAgo(safeDays - 1));
}

// Static exercise catalog used by the workout UI
const EXERCISES = [
  { id: 1, name: 'Push Up', category: 'Strength', subcategory: 'Upper Body', muscle_group: 'Chest/Triceps/Shoulders', difficulty: 'Beginner', equipment: 'Bodyweight' },
  { id: 2, name: 'Squat', category: 'Strength', subcategory: 'Lower Body', muscle_group: 'Quads/Glutes', difficulty: 'Beginner', equipment: 'Bodyweight' },
  { id: 3, name: 'Lunges', category: 'Strength', subcategory: 'Lower Body', muscle_group: 'Quads/Glutes/Hamstrings', difficulty: 'Beginner', equipment: 'Bodyweight' },
  { id: 4, name: 'Deadlift', category: 'Strength', subcategory: 'Lower Body', muscle_group: 'Posterior Chain', difficulty: 'Intermediate', equipment: 'Barbell' },
  { id: 5, name: 'Bench Press', category: 'Strength', subcategory: 'Upper Body', muscle_group: 'Chest/Triceps/Shoulders', difficulty: 'Intermediate', equipment: 'Barbell' },
  { id: 6, name: 'Overhead Press', category: 'Strength', subcategory: 'Upper Body', muscle_group: 'Shoulders/Triceps', difficulty: 'Intermediate', equipment: 'Dumbbell' },
  { id: 7, name: 'Pull Up', category: 'Strength', subcategory: 'Upper Body', muscle_group: 'Back/Biceps', difficulty: 'Intermediate', equipment: 'Bodyweight' },
  { id: 8, name: 'Plank', category: 'Core', subcategory: 'Core Stability', muscle_group: 'Core', difficulty: 'Beginner', equipment: 'Bodyweight' },
  { id: 9, name: 'Mountain Climber', category: 'Cardio', subcategory: 'HIIT', muscle_group: 'Full Body', difficulty: 'Beginner', equipment: 'Bodyweight' },
  { id: 10, name: 'Burpee', category: 'Cardio', subcategory: 'HIIT', muscle_group: 'Full Body', difficulty: 'Intermediate', equipment: 'Bodyweight' },
  { id: 11, name: 'Kettlebell Swing', category: 'Cardio', subcategory: 'Power', muscle_group: 'Glutes/Hamstrings/Back', difficulty: 'Intermediate', equipment: 'Kettlebell' },
  { id: 12, name: 'Cycling', category: 'Cardio', subcategory: 'Endurance', muscle_group: 'Lower Body', difficulty: 'Beginner', equipment: 'Bike' },
];

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.static(path.join(__dirname, '..')));

// Database setup
const db = new sqlite3.Database(path.join(__dirname, 'meals_database.db'), (err) => {
  if (err) {
    console.error('Error connecting to database:', err);
    return;
  }

  console.log('Connected to meals_database.db');
  db.serialize(() => {
    db.run(`
      CREATE TABLE IF NOT EXISTS users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        username TEXT,
        email TEXT,
        avatar TEXT,
        xp INTEGER DEFAULT 0,
        level INTEGER DEFAULT 1,
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP
      )
    `);

    db.run(`
      CREATE TABLE IF NOT EXISTS meals (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL DEFAULT 1,
        date DATE NOT NULL,
        name TEXT NOT NULL,
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP
      )
    `);

    db.run(`
      CREATE TABLE IF NOT EXISTS workout_logs (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL DEFAULT 1,
        workout_plan_id INTEGER,
        date DATE NOT NULL,
        status TEXT DEFAULT 'in_progress',
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP
      )
    `);

    db.run(`
      CREATE TABLE IF NOT EXISTS exercise_logs (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        workout_log_id INTEGER NOT NULL,
        exercise_id INTEGER,
        sets_completed INTEGER,
        reps_completed TEXT,
        weight_kg REAL,
        is_done INTEGER DEFAULT 0,
        notes TEXT,
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP
      )
    `);

    // Recreate exercises table to match the static catalog shape used by the UI
    db.run('DROP TABLE IF EXISTS exercises');
    db.run(`
      CREATE TABLE IF NOT EXISTS exercises (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        category TEXT,
        subcategory TEXT,
        muscle_group TEXT,
        difficulty TEXT,
        equipment TEXT
      )
    `);

    // Keep the DB exercise ids aligned with the static catalog used by the UI
    db.serialize(() => {
      const stmt = db.prepare(
        'INSERT OR REPLACE INTO exercises (id, name, category, subcategory, muscle_group, difficulty, equipment) VALUES (?, ?, ?, ?, ?, ?, ?)'
      );
      EXERCISES.forEach((ex) => {
        stmt.run(ex.id, ex.name, ex.category, ex.subcategory || null, ex.muscle_group || null, ex.difficulty || null, ex.equipment || null);
      });
      stmt.finalize();
    });

    db.run(`
      CREATE TABLE IF NOT EXISTS daily_steps (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL DEFAULT 1,
        date DATE NOT NULL,
        steps_total INTEGER DEFAULT 0,
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        UNIQUE(user_id, date)
      )
    `);

    db.run(`
      CREATE TABLE IF NOT EXISTS daily_hydration (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL DEFAULT 1,
        date DATE NOT NULL,
        glasses INTEGER DEFAULT 0,
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        UNIQUE(user_id, date)
      )
    `);

    db.run(`
      CREATE TABLE IF NOT EXISTS sleep_entries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL DEFAULT 1,
        date DATE NOT NULL,
        hours REAL NOT NULL,
        notes TEXT,
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP
      )
    `);

    db.run('CREATE INDEX IF NOT EXISTS idx_meals_user_date ON meals(user_id, date)');
    db.run('CREATE INDEX IF NOT EXISTS idx_workout_logs_user_date ON workout_logs(user_id, date)');
    db.run('CREATE INDEX IF NOT EXISTS idx_daily_steps_user_date ON daily_steps(user_id, date)');
    db.run('CREATE INDEX IF NOT EXISTS idx_daily_hydration_user_date ON daily_hydration(user_id, date)');
    db.run('CREATE INDEX IF NOT EXISTS idx_sleep_entries_user_date ON sleep_entries(user_id, date)');
  });
});

// Workout logs
app.get('/api/workout-logs/today', (req, res) => {
  const userId = parseUserId(req.query.user_id) || DEFAULT_USER_ID;
  const today = getLocalDateKey();

  db.get('SELECT * FROM workout_logs WHERE user_id = ? AND date = ?', [userId, today], (err, row) => {
    if (err) return res.status(500).json({ error: err.message });
    if (row) return res.json(row);

    db.run('INSERT INTO workout_logs (user_id, date, status) VALUES (?, ?, ?)', [userId, today, 'in_progress'], function (insertErr) {
      if (insertErr) return res.status(500).json({ error: insertErr.message });
      res.json({ id: this.lastID, user_id: userId, date: today, status: 'in_progress' });
    });
  });
});

app.get('/api/workout-logs/date/:date', (req, res) => {
  const userId = parseUserId(req.query.user_id) || DEFAULT_USER_ID;
  const date = req.params.date;

  db.get('SELECT * FROM workout_logs WHERE user_id = ? AND date = ?', [userId, date], (err, row) => {
    if (err) return res.status(500).json({ error: err.message });

    if (row) {
      const query = `
        SELECT el.*, e.name as exercise_name, e.category, e.equipment
        FROM exercise_logs el
        LEFT JOIN exercises e ON el.exercise_id = e.id
        WHERE el.workout_log_id = ?
        ORDER BY el.created_at ASC
      `;
      db.all(query, [row.id], (exErr, exercises) => {
        if (exErr) return res.status(500).json({ error: exErr.message });
        res.json({ ...row, exercises: exercises || [] });
      });
    } else {
      db.run('INSERT INTO workout_logs (user_id, date, status) VALUES (?, ?, ?)', [userId, date, 'in_progress'], function (insertErr) {
        if (insertErr) return res.status(500).json({ error: insertErr.message });
        res.json({ id: this.lastID, user_id: userId, date, status: 'in_progress', exercises: [] });
      });
    }
  });
});

app.get('/api/workout-logs/history', (req, res) => {
  const days = normalizeDaysInput(req.query.days);
  const userId = parseUserId(req.query.user_id) || DEFAULT_USER_ID;
  const cutoff = getHistoryCutoff(days);

  db.all('SELECT * FROM workout_logs WHERE user_id = ? AND date >= ? ORDER BY date DESC', [userId, cutoff], (err, logs) => {
    if (err) return res.status(500).json({ error: err.message });
    if (!logs || !logs.length) return res.json({ logs: [] });

    const ids = logs.map((l) => l.id);
    const placeholders = ids.map(() => '?').join(',');
    const exerciseQuery = `
      SELECT el.*, e.name as exercise_name, e.category, e.equipment
      FROM exercise_logs el
      LEFT JOIN exercises e ON el.exercise_id = e.id
      WHERE el.workout_log_id IN (${placeholders})
      ORDER BY el.created_at ASC
    `;

    db.all(exerciseQuery, ids, (exerciseErr, exercises) => {
      if (exerciseErr) return res.status(500).json({ error: exerciseErr.message });
      const grouped = {};
      (exercises || []).forEach((ex) => {
        grouped[ex.workout_log_id] = grouped[ex.workout_log_id] || [];
        grouped[ex.workout_log_id].push(ex);
      });
      const enriched = logs.map((log) => ({ ...log, exercises: grouped[log.id] || [] }));
      res.json({ logs: enriched });
    });
  });
});

// Exercise logs
app.get('/api/exercise-logs/today', (req, res) => {
  const userId = parseUserId(req.query.user_id) || DEFAULT_USER_ID;
  const today = getLocalDateKey();
  const query = `
    SELECT el.*, e.name as exercise_name, e.category, e.equipment
    FROM exercise_logs el
    JOIN workout_logs wl ON el.workout_log_id = wl.id
    LEFT JOIN exercises e ON el.exercise_id = e.id
    WHERE wl.user_id = ? AND wl.date = ?
    ORDER BY el.created_at ASC
  `;

  db.all(query, [userId, today], (err, rows) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ exercises: rows || [] });
  });
});

// Exercise catalog
app.get('/api/exercises', (req, res) => {
  const { category, difficulty, equipment, search } = req.query || {};
  const term = (search || '').toLowerCase();

  const filtered = EXERCISES.filter((ex) => {
    if (category && category !== 'All Categories' && ex.category !== category) return false;
    if (difficulty && difficulty !== 'All Levels' && ex.difficulty !== difficulty) return false;
    if (equipment && equipment !== 'All Equipment' && ex.equipment !== equipment) return false;
    if (term && !ex.name.toLowerCase().includes(term)) return false;
    return true;
  });

  res.json({ exercises: filtered });
});

app.post('/api/exercise-logs', (req, res) => {
  const { workout_log_id, exercise_id, sets_completed, reps_completed, weight_kg, notes } = req.body || {};
  if (!workout_log_id) return res.status(400).json({ error: 'workout_log_id is required' });

  const query = `
    INSERT INTO exercise_logs (workout_log_id, exercise_id, sets_completed, reps_completed, weight_kg, is_done, notes)
    VALUES (?, ?, ?, ?, ?, 0, ?)
  `;
  db.run(
    query,
    [workout_log_id, exercise_id || null, sets_completed || null, reps_completed || null, weight_kg || null, notes || ''],
    function (err) {
      if (err) return res.status(500).json({ error: err.message });
      res.json({ id: this.lastID, message: 'Exercise added successfully' });
    },
  );
});

app.put('/api/exercise-logs/:id', (req, res) => {
  const { sets_completed, reps_completed, weight_kg, is_done, notes } = req.body || {};
  const updates = [];
  const params = [];

  if (sets_completed !== undefined) {
    updates.push('sets_completed = ?');
    params.push(sets_completed);
  }
  if (reps_completed !== undefined) {
    updates.push('reps_completed = ?');
    params.push(reps_completed);
  }
  if (weight_kg !== undefined) {
    updates.push('weight_kg = ?');
    params.push(weight_kg);
  }
  if (is_done !== undefined) {
    updates.push('is_done = ?');
    params.push(is_done ? 1 : 0);
  }
  if (notes !== undefined) {
    updates.push('notes = ?');
    params.push(notes);
  }

  if (!updates.length) return res.status(400).json({ error: 'No fields to update' });
  params.push(req.params.id);

  db.run(`UPDATE exercise_logs SET ${updates.join(', ')} WHERE id = ?`, params, function (err) {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ updated: this.changes });
  });
});

// Meals
app.get('/api/meals/date/:date', (req, res) => {
  const date = req.params.date;
  if (!isDateKey(date)) return res.status(400).json({ error: 'Invalid date format' });
  const userId = parseUserId(req.query.user_id) || DEFAULT_USER_ID;

  db.all('SELECT * FROM meals WHERE user_id = ? AND date = ? ORDER BY created_at ASC', [userId, date], (err, rows) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ date, meals: rows || [] });
  });
});

app.post('/api/meals', (req, res) => {
  const { name, date, user_id } = req.body || {};
  if (!name || !date || !isDateKey(date)) return res.status(400).json({ error: 'Name and valid date are required' });
  const userId = parseUserId(user_id) || DEFAULT_USER_ID;

  db.run('INSERT INTO meals (user_id, date, name) VALUES (?, ?, ?)', [userId, date, name.trim()], function (err) {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ id: this.lastID, date, name, message: 'Meal added successfully' });
  });
});

app.delete('/api/meals/:id', (req, res) => {
  const { id } = req.params;
  db.run('DELETE FROM meals WHERE id = ?', [id], function (err) {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ deleted: this.changes });
  });
});

// Steps
app.get('/api/steps/date/:date', (req, res) => {
  const date = req.params.date;
  if (!isDateKey(date)) return res.status(400).json({ error: 'Invalid date format' });
  const userId = parseUserId(req.query.user_id) || DEFAULT_USER_ID;

  db.get('SELECT steps_total FROM daily_steps WHERE user_id = ? AND date = ?', [userId, date], (err, row) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ date, steps_total: row ? row.steps_total : 0 });
  });
});

app.post('/api/steps/date/:date', (req, res) => {
  const date = req.params.date;
  if (!isDateKey(date)) return res.status(400).json({ error: 'Invalid date format' });
  const stepsTotal = Number(req.body.steps_total ?? req.body.steps ?? 0);
  if (!Number.isFinite(stepsTotal) || stepsTotal < 0) return res.status(400).json({ error: 'Steps must be non-negative' });
  const userId = parseUserId(req.body.user_id) || parseUserId(req.query.user_id) || DEFAULT_USER_ID;

  const query = `
    INSERT INTO daily_steps (user_id, date, steps_total)
    VALUES (?, ?, ?)
    ON CONFLICT(user_id, date) DO UPDATE SET steps_total = excluded.steps_total, updated_at = CURRENT_TIMESTAMP
  `;
  db.run(query, [userId, date, Math.floor(stepsTotal)], function (err) {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ date, steps_total: Math.floor(stepsTotal) });
  });
});

app.get('/api/steps/history', (req, res) => {
  const days = normalizeDaysInput(req.query.days);
  const userId = parseUserId(req.query.user_id) || DEFAULT_USER_ID;
  const cutoff = getHistoryCutoff(days);

  db.all(
    'SELECT date, steps_total FROM daily_steps WHERE user_id = ? AND date >= ? ORDER BY date DESC LIMIT ?',
    [userId, cutoff, days],
    (err, rows) => {
      if (err) return res.status(500).json({ error: err.message });
      res.json({ history: rows || [] });
    },
  );
});

// Hydration
app.get('/api/hydration/date/:date', (req, res) => {
  const date = req.params.date;
  if (!isDateKey(date)) return res.status(400).json({ error: 'Invalid date format' });
  const userId = parseUserId(req.query.user_id) || DEFAULT_USER_ID;

  db.get('SELECT glasses FROM daily_hydration WHERE user_id = ? AND date = ?', [userId, date], (err, row) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ date, glasses: row ? row.glasses : 0 });
  });
});

app.post('/api/hydration/date/:date', (req, res) => {
  const date = req.params.date;
  if (!isDateKey(date)) return res.status(400).json({ error: 'Invalid date format' });
  const glasses = Number(req.body.glasses ?? req.body.amount ?? 0);
  if (!Number.isFinite(glasses) || glasses < 0) return res.status(400).json({ error: 'Glasses must be non-negative' });
  const userId = parseUserId(req.body.user_id) || parseUserId(req.query.user_id) || DEFAULT_USER_ID;

  const query = `
    INSERT INTO daily_hydration (user_id, date, glasses)
    VALUES (?, ?, ?)
    ON CONFLICT(user_id, date) DO UPDATE SET glasses = excluded.glasses, updated_at = CURRENT_TIMESTAMP
  `;
  db.run(query, [userId, date, Math.floor(glasses)], function (err) {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ date, glasses: Math.floor(glasses) });
  });
});

app.get('/api/hydration/history', (req, res) => {
  const days = normalizeDaysInput(req.query.days);
  const userId = parseUserId(req.query.user_id) || DEFAULT_USER_ID;
  const cutoff = getHistoryCutoff(days);

  db.all(
    'SELECT date, glasses FROM daily_hydration WHERE user_id = ? AND date >= ? ORDER BY date DESC LIMIT ?',
    [userId, cutoff, days],
    (err, rows) => {
      if (err) return res.status(500).json({ error: err.message });
      res.json({ history: rows || [] });
    },
  );
});

// Sleep
app.get('/api/sleep/date/:date', (req, res) => {
  const date = req.params.date;
  if (!isDateKey(date)) return res.status(400).json({ error: 'Invalid date format' });
  const userId = parseUserId(req.query.user_id) || DEFAULT_USER_ID;

  db.all('SELECT id, hours, notes, created_at FROM sleep_entries WHERE user_id = ? AND date = ? ORDER BY created_at ASC', [userId, date], (err, rows) => {
    if (err) return res.status(500).json({ error: err.message });
    const total = (rows || []).reduce((sum, entry) => sum + entry.hours, 0);
    res.json({ date, entries: rows || [], total_hours: Math.round(total * 100) / 100 });
  });
});

app.post('/api/sleep/date/:date', (req, res) => {
  const date = req.params.date;
  if (!isDateKey(date)) return res.status(400).json({ error: 'Invalid date format' });
  const hours = Number(req.body.hours);
  if (!Number.isFinite(hours) || hours <= 0) return res.status(400).json({ error: 'Hours must be greater than zero' });
  const notes = (req.body.notes || '').trim();
  const userId = parseUserId(req.body.user_id) || parseUserId(req.query.user_id) || DEFAULT_USER_ID;

  db.run('INSERT INTO sleep_entries (user_id, date, hours, notes) VALUES (?, ?, ?, ?)', [userId, date, hours, notes], function (err) {
    if (err) return res.status(500).json({ error: err.message });
    db.all('SELECT id, hours, notes, created_at FROM sleep_entries WHERE user_id = ? AND date = ? ORDER BY created_at ASC', [userId, date], (fetchErr, rows) => {
      if (fetchErr) return res.status(500).json({ error: fetchErr.message });
      const total = (rows || []).reduce((sum, entry) => sum + entry.hours, 0);
      res.json({ date, entries: rows || [], total_hours: Math.round(total * 100) / 100 });
    });
  });
});

app.get('/api/sleep/history', (req, res) => {
  const days = normalizeDaysInput(req.query.days);
  const userId = parseUserId(req.query.user_id) || DEFAULT_USER_ID;
  const cutoff = getHistoryCutoff(days);

  const query = `
    SELECT date, SUM(hours) as total_hours
    FROM sleep_entries
    WHERE user_id = ? AND date >= ?
    GROUP BY date
    ORDER BY date DESC
    LIMIT ?
  `;
  db.all(query, [userId, cutoff, days], (err, rows) => {
    if (err) return res.status(500).json({ error: err.message });
    const normalized = (rows || []).map((row) => ({ date: row.date, total_hours: Math.round(Number(row.total_hours) * 100) / 100 }));
    res.json({ history: normalized });
  });
});

app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
