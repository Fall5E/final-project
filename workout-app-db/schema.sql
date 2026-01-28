-- User accounts
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    avatar TEXT,
    xp INTEGER DEFAULT 0,
    level INTEGER DEFAULT 1,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Main exercises library (300+ exercises)
CREATE TABLE exercises (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    category TEXT NOT NULL,  -- CHEST, SHOULDERS, TRICEPS, BACK, LEGS
    subcategory TEXT NOT NULL,  -- Barbell, Dumbbell, Bodyweight, Cable, Machine
    muscle_group TEXT NOT NULL,
    difficulty TEXT NOT NULL,  -- Beginner, Intermediate, Advanced
    equipment TEXT NOT NULL,
    description TEXT,
    is_compound INTEGER DEFAULT 0,  -- 0=false, 1=true
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- User's workout plans
CREATE TABLE workout_plans (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    name TEXT NOT NULL,
    description TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Exercises in a workout plan
CREATE TABLE workout_plan_exercises (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    workout_plan_id INTEGER NOT NULL,
    exercise_id INTEGER NOT NULL,
    sets INTEGER DEFAULT 3,
    reps TEXT,  -- "8-12", "10", "AMRAP"
    rest_seconds INTEGER DEFAULT 60,
    order_index INTEGER,
    notes TEXT,
    FOREIGN KEY (workout_plan_id) REFERENCES workout_plans(id),
    FOREIGN KEY (exercise_id) REFERENCES exercises(id)
);

-- User's workout logs (Today's workout in your UI)
CREATE TABLE workout_logs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    workout_plan_id INTEGER,
    date DATE NOT NULL,
    status TEXT DEFAULT 'in_progress',  -- in_progress, completed
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (workout_plan_id) REFERENCES workout_plans(id)
);

-- Individual exercise logs
CREATE TABLE exercise_logs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    workout_log_id INTEGER NOT NULL,
    exercise_id INTEGER NOT NULL,
    sets_completed INTEGER,
    reps_completed TEXT,
    weight_kg REAL,
    is_done INTEGER DEFAULT 0,  -- 0=false, 1=true
    notes TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (workout_log_id) REFERENCES workout_logs(id),
    FOREIGN KEY (exercise_id) REFERENCES exercises(id)
);

-- Meals tracking
CREATE TABLE meals (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL DEFAULT 1,
    date DATE NOT NULL,
    name TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for better performance
CREATE INDEX idx_exercises_category ON exercises(category);
CREATE INDEX idx_exercises_difficulty ON exercises(difficulty);
CREATE INDEX idx_workout_logs_user_date ON workout_logs(user_id, date);
CREATE INDEX idx_meals_user_date ON meals(user_id, date);