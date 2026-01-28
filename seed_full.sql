-- =====================================================
-- COMPLETE WORKOUT DATABASE - 300+ EXERCISES
-- Push, Pull, and Legs Categories
-- =====================================================

-- =====================
-- 1. CHEST EXERCISES (PUSH)
-- =====================

-- Barbell
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Flat Barbell Bench Press', 'CHEST', 'Barbell', 'Chest, Triceps, Shoulders', 'Intermediate', 'Barbell', 1),
('Incline Barbell Bench Press', 'CHEST', 'Barbell', 'Upper Chest, Shoulders', 'Intermediate', 'Barbell', 1),
('Decline Barbell Bench Press', 'CHEST', 'Barbell', 'Lower Chest, Triceps', 'Intermediate', 'Barbell', 1),
('Close-Grip Bench Press', 'CHEST', 'Barbell', 'Triceps, Inner Chest', 'Intermediate', 'Barbell', 1),
('Guillotine Press', 'CHEST', 'Barbell', 'Upper Chest', 'Advanced', 'Barbell', 1),
('Reverse Grip Bench Press', 'CHEST', 'Barbell', 'Upper Chest, Triceps', 'Advanced', 'Barbell', 1),
('Floor Press', 'CHEST', 'Barbell', 'Chest, Triceps', 'Intermediate', 'Barbell', 1),
('Larsen Press', 'CHEST', 'Barbell', 'Chest, Core', 'Advanced', 'Barbell', 1),
('Paused Bench Press', 'CHEST', 'Barbell', 'Chest, Triceps', 'Intermediate', 'Barbell', 1);

-- Dumbbell
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Flat Dumbbell Press', 'CHEST', 'Dumbbell', 'Chest, Triceps, Shoulders', 'Beginner', 'Dumbbells', 1),
('Incline Dumbbell Press', 'CHEST', 'Dumbbell', 'Upper Chest, Shoulders', 'Beginner', 'Dumbbells', 1),
('Decline Dumbbell Press', 'CHEST', 'Dumbbell', 'Lower Chest, Triceps', 'Beginner', 'Dumbbells', 1),
('Dumbbell Flys (Flat)', 'CHEST', 'Dumbbell', 'Chest', 'Beginner', 'Dumbbells', 0),
('Dumbbell Flys (Incline)', 'CHEST', 'Dumbbell', 'Upper Chest', 'Beginner', 'Dumbbells', 0),
('Dumbbell Flys (Decline)', 'CHEST', 'Dumbbell', 'Lower Chest', 'Beginner', 'Dumbbells', 0),
('Dumbbell Pullover', 'CHEST', 'Dumbbell', 'Chest, Lats', 'Intermediate', 'Dumbbells', 1),
('Dumbbell Squeeze Press', 'CHEST', 'Dumbbell', 'Inner Chest, Triceps', 'Beginner', 'Dumbbells', 1),
('Around the World', 'CHEST', 'Dumbbell', 'Chest', 'Intermediate', 'Dumbbells', 0),
('Single-Arm Dumbbell Press', 'CHEST', 'Dumbbell', 'Chest, Core', 'Intermediate', 'Dumbbells', 1),
('Alternating Dumbbell Press', 'CHEST', 'Dumbbell', 'Chest, Core', 'Intermediate', 'Dumbbells', 1),
('Crush Press', 'CHEST', 'Dumbbell', 'Inner Chest', 'Beginner', 'Dumbbells', 0);

-- Machine & Cable
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Machine Chest Press', 'CHEST', 'Machine', 'Chest, Triceps', 'Beginner', 'Machine', 1),
('Smith Machine Bench Press (Flat)', 'CHEST', 'Machine', 'Chest, Triceps', 'Beginner', 'Smith Machine', 1),
('Smith Machine Bench Press (Incline)', 'CHEST', 'Machine', 'Upper Chest', 'Beginner', 'Smith Machine', 1),
('Smith Machine Bench Press (Decline)', 'CHEST', 'Machine', 'Lower Chest', 'Beginner', 'Smith Machine', 1),
('Pec Deck Machine', 'CHEST', 'Machine', 'Chest', 'Beginner', 'Machine', 0),
('Cable Crossover (High-to-Low)', 'CHEST', 'Cable', 'Lower Chest', 'Intermediate', 'Cable Machine', 0),
('Cable Crossover (Middle)', 'CHEST', 'Cable', 'Chest', 'Intermediate', 'Cable Machine', 0),
('Cable Flys (Low-to-High)', 'CHEST', 'Cable', 'Upper Chest', 'Intermediate', 'Cable Machine', 0),
('Cable Press (Standing)', 'CHEST', 'Cable', 'Chest, Triceps, Core', 'Intermediate', 'Cable Machine', 1),
('Cable Press (Seated)', 'CHEST', 'Cable', 'Chest, Triceps', 'Intermediate', 'Cable Machine', 1),
('Hammer Strength Chest Press', 'CHEST', 'Machine', 'Chest, Triceps', 'Beginner', 'Machine', 1),
('Converging Chest Press Machine', 'CHEST', 'Machine', 'Chest', 'Beginner', 'Machine', 1),
('Leverage Chest Press', 'CHEST', 'Machine', 'Chest, Triceps', 'Beginner', 'Machine', 1),
('Chest Dip Machine', 'CHEST', 'Machine', 'Chest, Triceps', 'Beginner', 'Machine', 1);

-- Bodyweight
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Push Up (Standard)', 'CHEST', 'Bodyweight', 'Chest, Triceps, Shoulders', 'Beginner', 'None', 1),
('Wide Grip Push Up', 'CHEST', 'Bodyweight', 'Chest', 'Beginner', 'None', 1),
('Diamond Push Up', 'CHEST', 'Bodyweight', 'Triceps, Inner Chest', 'Intermediate', 'None', 1),
('Incline Push Up', 'CHEST', 'Bodyweight', 'Chest, Triceps', 'Beginner', 'Bench', 1),
('Decline Push Up', 'CHEST', 'Bodyweight', 'Upper Chest, Shoulders', 'Intermediate', 'Bench', 1),
('Archer Push Up', 'CHEST', 'Bodyweight', 'Chest, Core', 'Advanced', 'None', 1),
('Pike Push Up', 'CHEST', 'Bodyweight', 'Shoulders, Upper Chest', 'Intermediate', 'None', 1),
('Clapping Push Up', 'CHEST', 'Bodyweight', 'Chest, Power', 'Advanced', 'None', 1),
('Plyometric Push Up', 'CHEST', 'Bodyweight', 'Chest, Power', 'Advanced', 'None', 1),
('Weighted Push Up', 'CHEST', 'Bodyweight', 'Chest, Triceps', 'Intermediate', 'Weight Vest', 1),
('Chest Dips', 'CHEST', 'Bodyweight', 'Chest, Triceps', 'Intermediate', 'Dip Bar', 1),
('Knuckle Push Up', 'CHEST', 'Bodyweight', 'Chest, Triceps, Wrists', 'Intermediate', 'None', 1),
('Pseudo Planche Push Up', 'CHEST', 'Bodyweight', 'Chest, Shoulders, Core', 'Advanced', 'None', 1),
('Ring Push Up', 'CHEST', 'Bodyweight', 'Chest, Core', 'Advanced', 'Rings', 1),
('Typewriter Push Up', 'CHEST', 'Bodyweight', 'Chest, Core', 'Advanced', 'None', 1),
('Spiderman Push Up', 'CHEST', 'Bodyweight', 'Chest, Core, Obliques', 'Intermediate', 'None', 1),
('Explosive Push Up', 'CHEST', 'Bodyweight', 'Chest, Power', 'Advanced', 'None', 1);

-- =====================
-- 2. SHOULDER EXERCISES (PUSH)
-- =====================

-- Overhead Pressing
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Standing Military Press', 'SHOULDERS', 'Barbell', 'Shoulders, Triceps, Core', 'Intermediate', 'Barbell', 1),
('Seated Barbell Overhead Press', 'SHOULDERS', 'Barbell', 'Shoulders, Triceps', 'Intermediate', 'Barbell', 1),
('Behind-the-Neck Press', 'SHOULDERS', 'Barbell', 'Shoulders', 'Advanced', 'Barbell', 1),
('Push Press', 'SHOULDERS', 'Barbell', 'Shoulders, Legs, Core', 'Intermediate', 'Barbell', 1),
('Dumbbell Shoulder Press (Seated)', 'SHOULDERS', 'Dumbbell', 'Shoulders, Triceps', 'Beginner', 'Dumbbells', 1),
('Dumbbell Shoulder Press (Standing)', 'SHOULDERS', 'Dumbbell', 'Shoulders, Core', 'Intermediate', 'Dumbbells', 1),
('Arnold Press', 'SHOULDERS', 'Dumbbell', 'Shoulders, Triceps', 'Intermediate', 'Dumbbells', 1),
('Single-Arm Dumbbell Press', 'SHOULDERS', 'Dumbbell', 'Shoulders, Core', 'Intermediate', 'Dumbbells', 1),
('Landmine Press', 'SHOULDERS', 'Barbell', 'Shoulders, Core', 'Intermediate', 'Barbell', 1),
('Z Press', 'SHOULDERS', 'Barbell', 'Shoulders, Core', 'Advanced', 'Barbell', 1),
('Bradford Press', 'SHOULDERS', 'Barbell', 'Shoulders', 'Intermediate', 'Barbell', 1),
('Kettlebell Bottoms-Up Press', 'SHOULDERS', 'Other', 'Shoulders, Core', 'Advanced', 'Kettlebell', 1),
('Log Press', 'SHOULDERS', 'Other', 'Shoulders, Triceps', 'Advanced', 'Log', 1);

-- Lateral/Side Delts
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Dumbbell Lateral Raise', 'SHOULDERS', 'Dumbbell', 'Side Delts', 'Beginner', 'Dumbbells', 0),
('Cable Lateral Raise', 'SHOULDERS', 'Cable', 'Side Delts', 'Intermediate', 'Cable Machine', 0),
('Machine Lateral Raise', 'SHOULDERS', 'Machine', 'Side Delts', 'Beginner', 'Machine', 0),
('Side Lying Lateral Raise', 'SHOULDERS', 'Dumbbell', 'Side Delts', 'Intermediate', 'Dumbbells', 0),
('Leaning Cable Lateral Raise', 'SHOULDERS', 'Cable', 'Side Delts', 'Intermediate', 'Cable Machine', 0),
('Plate Lateral Raise', 'SHOULDERS', 'Other', 'Side Delts', 'Beginner', 'Weight Plate', 0),
('W Raise', 'SHOULDERS', 'Dumbbell', 'Side Delts, Rear Delts', 'Intermediate', 'Dumbbells', 0),
('Lu Raise', 'SHOULDERS', 'Dumbbell', 'Side Delts, Front Delts', 'Intermediate', 'Dumbbells', 0);

-- Front Delts
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Dumbbell Front Raise', 'SHOULDERS', 'Dumbbell', 'Front Delts', 'Beginner', 'Dumbbells', 0),
('Cable Front Raise', 'SHOULDERS', 'Cable', 'Front Delts', 'Beginner', 'Cable Machine', 0),
('Plate Front Raise', 'SHOULDERS', 'Other', 'Front Delts', 'Beginner', 'Weight Plate', 0),
('Barbell Front Raise', 'SHOULDERS', 'Barbell', 'Front Delts', 'Intermediate', 'Barbell', 0),
('Alternating Front Raise', 'SHOULDERS', 'Dumbbell', 'Front Delts', 'Beginner', 'Dumbbells', 0);

-- Compound/Multi-Angle
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Upright Row (Barbell)', 'SHOULDERS', 'Barbell', 'Shoulders, Traps', 'Intermediate', 'Barbell', 1),
('Upright Row (Dumbbell)', 'SHOULDERS', 'Dumbbell', 'Shoulders, Traps', 'Intermediate', 'Dumbbells', 1),
('Upright Row (Cable)', 'SHOULDERS', 'Cable', 'Shoulders, Traps', 'Intermediate', 'Cable Machine', 1),
('Machine Shoulder Press', 'SHOULDERS', 'Machine', 'Shoulders, Triceps', 'Beginner', 'Machine', 1),
('Smith Machine Shoulder Press', 'SHOULDERS', 'Machine', 'Shoulders, Triceps', 'Beginner', 'Smith Machine', 1),
('Bus Driver', 'SHOULDERS', 'Other', 'Shoulders', 'Intermediate', 'Weight Plate', 0),
('Six Ways', 'SHOULDERS', 'Dumbbell', 'Shoulders', 'Advanced', 'Dumbbells', 0);

-- Bodyweight
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Pike Push Up', 'SHOULDERS', 'Bodyweight', 'Shoulders', 'Intermediate', 'None', 1),
('Handstand Push Up', 'SHOULDERS', 'Bodyweight', 'Shoulders, Triceps', 'Advanced', 'Wall', 1),
('Wall Walk', 'SHOULDERS', 'Bodyweight', 'Shoulders, Core', 'Advanced', 'Wall', 1),
('Hindu Push Up', 'SHOULDERS', 'Bodyweight', 'Shoulders, Chest, Core', 'Intermediate', 'None', 1),
('Handstand Hold', 'SHOULDERS', 'Bodyweight', 'Shoulders, Core', 'Advanced', 'Wall', 1),
('Wall Handstand Push Up', 'SHOULDERS', 'Bodyweight', 'Shoulders, Triceps', 'Advanced', 'Wall', 1);

-- =====================
-- 3. TRICEPS EXERCISES (PUSH)
-- =====================

-- Overhead Extensions
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Overhead Tricep Extension (Dumbbell)', 'TRICEPS', 'Dumbbell', 'Triceps', 'Beginner', 'Dumbbells', 0),
('Overhead Tricep Extension (Barbell)', 'TRICEPS', 'Barbell', 'Triceps', 'Intermediate', 'Barbell', 0),
('Seated Overhead Dumbbell Extension', 'TRICEPS', 'Dumbbell', 'Triceps', 'Beginner', 'Dumbbells', 0),
('Single-Arm Overhead Extension', 'TRICEPS', 'Dumbbell', 'Triceps', 'Beginner', 'Dumbbells', 0),
('French Press', 'TRICEPS', 'Barbell', 'Triceps', 'Intermediate', 'EZ Bar', 0),
('EZ Bar Overhead Extension', 'TRICEPS', 'Barbell', 'Triceps', 'Intermediate', 'EZ Bar', 0);

-- Lying Extensions
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Skullcrushers (EZ Bar)', 'TRICEPS', 'Barbell', 'Triceps', 'Intermediate', 'EZ Bar', 0),
('Skullcrushers (Barbell)', 'TRICEPS', 'Barbell', 'Triceps', 'Intermediate', 'Barbell', 0),
('Decline Skullcrushers', 'TRICEPS', 'Barbell', 'Triceps', 'Intermediate', 'EZ Bar', 0),
('Dumbbell Skullcrushers', 'TRICEPS', 'Dumbbell', 'Triceps', 'Intermediate', 'Dumbbells', 0),
('Rolling Tricep Extension', 'TRICEPS', 'Barbell', 'Triceps', 'Intermediate', 'EZ Bar', 0),
('JM Press', 'TRICEPS', 'Barbell', 'Triceps', 'Advanced', 'Barbell', 0);

-- Other Free Weight
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Tricep Kickback', 'TRICEPS', 'Dumbbell', 'Triceps', 'Beginner', 'Dumbbells', 0),
('Tate Press', 'TRICEPS', 'Dumbbell', 'Triceps', 'Intermediate', 'Dumbbells', 0),
('Close-Grip Bench Press', 'TRICEPS', 'Barbell', 'Triceps, Chest', 'Intermediate', 'Barbell', 1),
('Board Press', 'TRICEPS', 'Barbell', 'Triceps, Chest', 'Intermediate', 'Barbell', 1),
('Close-Grip Floor Press', 'TRICEPS', 'Barbell', 'Triceps, Chest', 'Intermediate', 'Barbell', 1);

-- Cable
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Tricep Pushdown (Rope)', 'TRICEPS', 'Cable', 'Triceps', 'Beginner', 'Cable Machine', 0),
('Tricep Pushdown (Straight Bar)', 'TRICEPS', 'Cable', 'Triceps', 'Beginner', 'Cable Machine', 0),
('Tricep Pushdown (V-Bar)', 'TRICEPS', 'Cable', 'Triceps', 'Beginner', 'Cable Machine', 0),
('Reverse Grip Pushdown', 'TRICEPS', 'Cable', 'Triceps', 'Beginner', 'Cable Machine', 0),
('Single-Arm Cable Extension', 'TRICEPS', 'Cable', 'Triceps', 'Intermediate', 'Cable Machine', 0),
('Overhead Cable Extension', 'TRICEPS', 'Cable', 'Triceps', 'Intermediate', 'Cable Machine', 0),
('Cable Kickback', 'TRICEPS', 'Cable', 'Triceps', 'Beginner', 'Cable Machine', 0),
('Cross-Body Cable Extension', 'TRICEPS', 'Cable', 'Triceps', 'Intermediate', 'Cable Machine', 0);

-- Machine
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Machine Tricep Extension', 'TRICEPS', 'Machine', 'Triceps', 'Beginner', 'Machine', 0),
('Assisted Dip Machine', 'TRICEPS', 'Machine', 'Triceps, Chest', 'Beginner', 'Machine', 1),
('Tricep Press Machine', 'TRICEPS', 'Machine', 'Triceps', 'Beginner', 'Machine', 0);

-- Bodyweight
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Bench Dips', 'TRICEPS', 'Bodyweight', 'Triceps, Chest', 'Beginner', 'Bench', 1),
('Parallel Bar Dips (Tricep Focus)', 'TRICEPS', 'Bodyweight', 'Triceps', 'Intermediate', 'Dip Bar', 1),
('Tiger Bend Push Up', 'TRICEPS', 'Bodyweight', 'Triceps, Chest', 'Advanced', 'None', 1),
('Sphinx Push Up', 'TRICEPS', 'Bodyweight', 'Triceps', 'Intermediate', 'None', 1),
('Close-Grip Push Up', 'TRICEPS', 'Bodyweight', 'Triceps, Chest', 'Beginner', 'None', 1),
('Tricep Extension on Floor', 'TRICEPS', 'Bodyweight', 'Triceps', 'Intermediate', 'None', 0);

-- =====================
-- 4. BACK EXERCISES (PULL)
-- =====================

-- Vertical Pulls (Lats Width)
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Pull Up (Wide Grip)', 'BACK', 'Vertical Pull', 'Lats, Biceps', 'Intermediate', 'Pull Up Bar', 1),
('Chin Up', 'BACK', 'Vertical Pull', 'Lats, Biceps', 'Intermediate', 'Pull Up Bar', 1),
('Neutral Grip Pull Up', 'BACK', 'Vertical Pull', 'Lats, Biceps', 'Intermediate', 'Pull Up Bar', 1),
('Lat Pulldown (Wide Grip)', 'BACK', 'Vertical Pull', 'Lats, Biceps', 'Beginner', 'Cable Machine', 1),
('Lat Pulldown (Reverse Grip)', 'BACK', 'Vertical Pull', 'Lats, Biceps', 'Beginner', 'Cable Machine', 1),
('Lat Pulldown (Close Grip V-Bar)', 'BACK', 'Vertical Pull', 'Lats, Biceps', 'Beginner', 'Cable Machine', 1),
('Straight-Arm Pulldown', 'BACK', 'Vertical Pull', 'Lats', 'Intermediate', 'Cable Machine', 0),
('Single-Arm Lat Pulldown', 'BACK', 'Vertical Pull', 'Lats, Core', 'Intermediate', 'Cable Machine', 1),
('Assisted Pull Up Machine', 'BACK', 'Vertical Pull', 'Lats, Biceps', 'Beginner', 'Machine', 1);

-- Horizontal Pulls (Back Thickness)
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Barbell Bent Over Row', 'BACK', 'Horizontal Pull', 'Back, Biceps, Rear Delts', 'Intermediate', 'Barbell', 1),
('Pendlay Row', 'BACK', 'Horizontal Pull', 'Back, Biceps', 'Intermediate', 'Barbell', 1),
('Yates Row', 'BACK', 'Horizontal Pull', 'Back, Biceps', 'Intermediate', 'Barbell', 1),
('Single-Arm Dumbbell Row', 'BACK', 'Horizontal Pull', 'Back, Biceps', 'Beginner', 'Dumbbells', 1),
('Seated Cable Row (Wide Grip)', 'BACK', 'Horizontal Pull', 'Back, Biceps', 'Beginner', 'Cable Machine', 1),
('Seated Cable Row (Close Grip)', 'BACK', 'Horizontal Pull', 'Back, Biceps', 'Beginner', 'Cable Machine', 1),
('T-Bar Row (Chest Supported)', 'BACK', 'Horizontal Pull', 'Back, Biceps', 'Intermediate', 'T-Bar', 1),
('T-Bar Row (Free Standing)', 'BACK', 'Horizontal Pull', 'Back, Biceps, Core', 'Intermediate', 'T-Bar', 1),
('Meadows Row', 'BACK', 'Horizontal Pull', 'Lats, Core', 'Advanced', 'Barbell', 1),
('Seal Row', 'BACK', 'Horizontal Pull', 'Back, Biceps', 'Intermediate', 'Barbell', 1),
('Inverted Row', 'BACK', 'Horizontal Pull', 'Back, Biceps', 'Beginner', 'Bar', 1),
('Machine Row (Unilateral)', 'BACK', 'Horizontal Pull', 'Back, Biceps', 'Beginner', 'Machine', 1),
('Machine Row (Bilateral)', 'BACK', 'Horizontal Pull', 'Back, Biceps', 'Beginner', 'Machine', 1);

-- Spinal Erectors (Lower Back)
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Conventional Deadlift', 'BACK', 'Spinal Erectors', 'Full Body, Back, Legs', 'Advanced', 'Barbell', 1),
('Rack Pull', 'BACK', 'Spinal Erectors', 'Back, Traps, Glutes', 'Intermediate', 'Barbell', 1),
('Back Extension', 'BACK', 'Spinal Erectors', 'Lower Back, Glutes', 'Beginner', 'Machine', 0),
('Hyperextension', 'BACK', 'Spinal Erectors', 'Lower Back, Glutes, Hamstrings', 'Beginner', 'Machine', 0),
('Superman Hold', 'BACK', 'Spinal Erectors', 'Lower Back, Core', 'Beginner', 'None', 0);

-- =====================
-- 5. BICEPS EXERCISES (PULL)
-- =====================

-- Barbell & EZ Bar
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Barbell Curl', 'BICEPS', 'Barbell', 'Biceps', 'Beginner', 'Barbell', 0),
('EZ Bar Curl', 'BICEPS', 'Barbell', 'Biceps', 'Beginner', 'EZ Bar', 0),
('Reverse Grip Barbell Curl', 'BICEPS', 'Barbell', 'Biceps, Forearms', 'Intermediate', 'Barbell', 0),
('Drag Curl', 'BICEPS', 'Barbell', 'Biceps', 'Intermediate', 'Barbell', 0),
('Spider Curl', 'BICEPS', 'Barbell', 'Biceps', 'Intermediate', 'EZ Bar', 0);

-- Dumbbell
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Standing Dumbbell Curl', 'BICEPS', 'Dumbbell', 'Biceps', 'Beginner', 'Dumbbells', 0),
('Seated Dumbbell Curl', 'BICEPS', 'Dumbbell', 'Biceps', 'Beginner', 'Dumbbells', 0),
('Hammer Curl', 'BICEPS', 'Dumbbell', 'Biceps, Brachialis', 'Beginner', 'Dumbbells', 0),
('Incline Dumbbell Curl', 'BICEPS', 'Dumbbell', 'Biceps', 'Intermediate', 'Dumbbells', 0),
('Concentration Curl', 'BICEPS', 'Dumbbell', 'Biceps', 'Beginner', 'Dumbbells', 0),
('Zottman Curl', 'BICEPS', 'Dumbbell', 'Biceps, Forearms', 'Intermediate', 'Dumbbells', 0),
('Cross-Body Hammer Curl', 'BICEPS', 'Dumbbell', 'Biceps, Brachialis', 'Beginner', 'Dumbbells', 0);

-- Cables & Machines
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Cable Curl (Straight Bar)', 'BICEPS', 'Cable', 'Biceps', 'Beginner', 'Cable Machine', 0),
('Cable Curl (Rope)', 'BICEPS', 'Cable', 'Biceps', 'Beginner', 'Cable Machine', 0),
('Bayesian Curl', 'BICEPS', 'Cable', 'Biceps', 'Intermediate', 'Cable Machine', 0),
('Preacher Curl Machine', 'BICEPS', 'Machine', 'Biceps', 'Beginner', 'Machine', 0),
('High Cable Curl (Crucifix)', 'BICEPS', 'Cable', 'Biceps', 'Intermediate', 'Cable Machine', 0),
('Lying Cable Curl', 'BICEPS', 'Cable', 'Biceps', 'Intermediate', 'Cable Machine', 0);

-- =====================
-- 6. REAR DELTS (PULL)
-- =====================

INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Face Pulls', 'REAR_DELTS', 'Cable', 'Rear Delts, Traps', 'Beginner', 'Cable Machine', 0),
('Dumbbell Reverse Fly', 'REAR_DELTS', 'Dumbbell', 'Rear Delts', 'Beginner', 'Dumbbells', 0),
('Bent-Over Lateral Raise', 'REAR_DELTS', 'Dumbbell', 'Rear Delts', 'Beginner', 'Dumbbells', 0),
('Reverse Pec Deck Machine', 'REAR_DELTS', 'Machine', 'Rear Delts', 'Beginner', 'Machine', 0),
('Cable Rear Delt Fly', 'REAR_DELTS', 'Cable', 'Rear Delts', 'Intermediate', 'Cable Machine', 0),
('Band Pull-Aparts', 'REAR_DELTS', 'Other', 'Rear Delts, Traps', 'Beginner', 'Resistance Band', 0);

-- =====================
-- 7. TRAPS (PULL)
-- =====================

INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Barbell Shrug', 'TRAPS', 'Barbell', 'Traps', 'Beginner', 'Barbell', 0),
('Dumbbell Shrug', 'TRAPS', 'Dumbbell', 'Traps', 'Beginner', 'Dumbbells', 0),
('Smith Machine Shrug', 'TRAPS', 'Machine', 'Traps', 'Beginner', 'Smith Machine', 0),
('Farmers Walk', 'TRAPS', 'Other', 'Traps, Forearms, Core', 'Intermediate', 'Dumbbells', 1),
('Kelso Shrug', 'TRAPS', 'Other', 'Traps', 'Intermediate', 'Bench', 0);

-- =====================
-- 8. QUADS (LEGS)
-- =====================

-- Squat Variations
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Barbell Back Squat (High Bar)', 'QUADS', 'Barbell', 'Quads, Glutes, Core', 'Intermediate', 'Barbell', 1),
('Barbell Back Squat (Low Bar)', 'QUADS', 'Barbell', 'Quads, Glutes, Back', 'Intermediate', 'Barbell', 1),
('Front Squat', 'QUADS', 'Barbell', 'Quads, Core', 'Advanced', 'Barbell', 1),
('Zercher Squat', 'QUADS', 'Barbell', 'Quads, Core', 'Advanced', 'Barbell', 1),
('Goblet Squat', 'QUADS', 'Dumbbell', 'Quads, Glutes', 'Beginner', 'Dumbbells', 1),
('Overhead Squat', 'QUADS', 'Barbell', 'Quads, Core, Shoulders', 'Advanced', 'Barbell', 1),
('Box Squat', 'QUADS', 'Barbell', 'Quads, Glutes', 'Intermediate', 'Barbell', 1),
('Safety Bar Squat', 'QUADS', 'Barbell', 'Quads, Glutes', 'Intermediate', 'Safety Bar', 1);

-- Unilateral (Single Leg)
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Bulgarian Split Squat', 'QUADS', 'Unilateral', 'Quads, Glutes', 'Intermediate', 'Dumbbells', 1),
('Forward Lunge (Walking)', 'QUADS', 'Unilateral', 'Quads, Glutes', 'Beginner', 'Dumbbells', 1),
('Forward Lunge (Static)', 'QUADS', 'Unilateral', 'Quads, Glutes', 'Beginner', 'Dumbbells', 1),
('Reverse Lunge', 'QUADS', 'Unilateral', 'Quads, Glutes', 'Beginner', 'Dumbbells', 1),
('Step Up', 'QUADS', 'Unilateral', 'Quads, Glutes', 'Beginner', 'Dumbbells', 1),
('Pistol Squat', 'QUADS', 'Unilateral', 'Quads, Balance', 'Advanced', 'None', 1),
('Split Squat', 'QUADS', 'Unilateral', 'Quads, Glutes', 'Beginner', 'Dumbbells', 1);

-- Machines
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Leg Press (45 Degree)', 'QUADS', 'Machine', 'Quads, Glutes', 'Beginner', 'Machine', 1),
('Leg Press (Horizontal)', 'QUADS', 'Machine', 'Quads, Glutes', 'Beginner', 'Machine', 1),
('Hack Squat Machine', 'QUADS', 'Machine', 'Quads, Glutes', 'Beginner', 'Machine', 1),
('Pendulum Squat', 'QUADS', 'Machine', 'Quads', 'Intermediate', 'Machine', 1),
('Leg Extension', 'QUADS', 'Machine', 'Quads', 'Beginner', 'Machine', 0),
('Belt Squat', 'QUADS', 'Machine', 'Quads, Glutes', 'Intermediate', 'Belt Squat', 1),
('Sissy Squat', 'QUADS', 'Bodyweight', 'Quads', 'Advanced', 'None', 0),
('Smith Machine Squat', 'QUADS', 'Machine', 'Quads, Glutes', 'Beginner', 'Smith Machine', 1);

-- =====================
-- 9. HAMSTRINGS & GLUTES (LEGS)
-- =====================

-- Deadlift Variations
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Conventional Deadlift', 'HAMSTRINGS', 'Barbell', 'Hamstrings, Glutes, Back', 'Advanced', 'Barbell', 1),
('Sumo Deadlift', 'HAMSTRINGS', 'Barbell', 'Glutes, Adductors, Hamstrings', 'Advanced', 'Barbell', 1),
('Romanian Deadlift (RDL)', 'HAMSTRINGS', 'Barbell', 'Hamstrings, Glutes', 'Intermediate', 'Barbell', 1),
('Stiff-Legged Deadlift', 'HAMSTRINGS', 'Barbell', 'Hamstrings, Lower Back', 'Intermediate', 'Barbell', 1),
('Trap Bar Deadlift', 'HAMSTRINGS', 'Other', 'Hamstrings, Glutes, Quads', 'Intermediate', 'Trap Bar', 1),
('Single-Leg RDL', 'HAMSTRINGS', 'Unilateral', 'Hamstrings, Glutes, Balance', 'Intermediate', 'Dumbbells', 1);

-- Hip Thrust & Bridge
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Barbell Hip Thrust', 'GLUTES', 'Barbell', 'Glutes, Hamstrings', 'Intermediate', 'Barbell', 1),
('Glute Bridge (Floor)', 'GLUTES', 'Bodyweight', 'Glutes, Hamstrings', 'Beginner', 'None', 0),
('Glute Bridge (Bench)', 'GLUTES', 'Bodyweight', 'Glutes, Hamstrings', 'Beginner', 'Bench', 0),
('Kas Glute Bridge', 'GLUTES', 'Barbell', 'Glutes', 'Intermediate', 'Barbell', 0),
('Cable Pull Through', 'GLUTES', 'Cable', 'Glutes, Hamstrings', 'Beginner', 'Cable Machine', 1),
('Single-Leg Hip Thrust', 'GLUTES', 'Unilateral', 'Glutes', 'Intermediate', 'None', 0);

-- Hamstring Isolation
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Lying Leg Curl', 'HAMSTRINGS', 'Machine', 'Hamstrings', 'Beginner', 'Machine', 0),
('Seated Leg Curl', 'HAMSTRINGS', 'Machine', 'Hamstrings', 'Beginner', 'Machine', 0),
('Standing Leg Curl', 'HAMSTRINGS', 'Machine', 'Hamstrings', 'Beginner', 'Machine', 0),
('Nordic Hamstring Curl', 'HAMSTRINGS', 'Bodyweight', 'Hamstrings', 'Advanced', 'None', 0),
('Glute Ham Raise (GHR)', 'HAMSTRINGS', 'Machine', 'Hamstrings, Glutes', 'Advanced', 'Machine', 0),
('Swiss Ball Hamstring Curl', 'HAMSTRINGS', 'Bodyweight', 'Hamstrings, Core', 'Intermediate', 'Swiss Ball', 0);

-- Swings
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Kettlebell Swing (Russian)', 'GLUTES', 'Other', 'Glutes, Hamstrings, Core', 'Intermediate', 'Kettlebell', 1),
('Kettlebell Swing (American)', 'GLUTES', 'Other', 'Glutes, Hamstrings, Shoulders', 'Advanced', 'Kettlebell', 1),
('Dumbbell Swing', 'GLUTES', 'Dumbbell', 'Glutes, Hamstrings, Core', 'Intermediate', 'Dumbbells', 1);

-- =====================
-- 10. CALVES & TIBIALIS (LEGS)
-- =====================

-- Calves
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Standing Calf Raise (Machine)', 'CALVES', 'Machine', 'Gastrocnemius', 'Beginner', 'Machine', 0),
('Standing Calf Raise (Smith Machine)', 'CALVES', 'Machine', 'Gastrocnemius', 'Beginner', 'Smith Machine', 0),
('Standing Calf Raise (Dumbbell)', 'CALVES', 'Dumbbell', 'Gastrocnemius', 'Beginner', 'Dumbbells', 0),
('Seated Calf Raise', 'CALVES', 'Machine', 'Soleus', 'Beginner', 'Machine', 0),
('Donkey Calf Raise', 'CALVES', 'Other', 'Gastrocnemius', 'Intermediate', 'Partner/Machine', 0),
('Leg Press Calf Raise', 'CALVES', 'Machine', 'Calves', 'Beginner', 'Leg Press', 0),
('Single-Leg Calf Raise', 'CALVES', 'Bodyweight', 'Calves', 'Beginner', 'None', 0);

-- Tibialis
INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Tibialis Raise', 'TIBIALIS', 'Bodyweight', 'Tibialis Anterior', 'Beginner', 'Wall', 0),
('Tib Bar Raise', 'TIBIALIS', 'Other', 'Tibialis Anterior', 'Beginner', 'Tib Bar', 0);

-- =====================
-- 11. ADDUCTORS & ABDUCTORS (LEGS)
-- =====================

INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Hip Abduction Machine', 'ABDUCTORS', 'Machine', 'Glute Medius, Abductors', 'Beginner', 'Machine', 0),
('Hip Adduction Machine', 'ADDUCTORS', 'Machine', 'Inner Thighs, Adductors', 'Beginner', 'Machine', 0),
('Copenhagen Plank', 'ADDUCTORS', 'Bodyweight', 'Adductors, Core', 'Advanced', 'Bench', 0),
('Cable Hip Abduction', 'ABDUCTORS', 'Cable', 'Glute Medius', 'Beginner', 'Cable Machine', 0),
('Banded Lateral Walk', 'ABDUCTORS', 'Other', 'Glute Medius, Abductors', 'Beginner', 'Resistance Band', 0);

-- =====================
-- 12. LATERAL & ROTATIONAL (LEGS)
-- =====================

INSERT INTO exercises (name, category, subcategory, muscle_group, difficulty, equipment, is_compound) VALUES
('Cossack Squat', 'QUADS', 'Lateral', 'Quads, Adductors, Mobility', 'Intermediate', 'None', 1),
('Lateral Lunge', 'QUADS', 'Lateral', 'Quads, Adductors, Glutes', 'Beginner', 'Dumbbells', 1),
('Curtsy Lunge', 'GLUTES', 'Lateral', 'Glutes, Quads', 'Intermediate', 'Dumbbells', 1);

-- =====================
-- SAMPLE DATA (Matching your UI)
-- =====================

-- Create a sample workout plan
INSERT INTO workout_plans (user_id, name, description) VALUES
(1, 'Push Day', 'Chest, Shoulders, and Triceps workout');

-- Add exercises to the plan
INSERT INTO workout_plan_exercises (workout_plan_id, exercise_id, sets, reps, order_index)
SELECT 1, id, 4, '8-10', 1 FROM exercises WHERE name = 'Flat Barbell Bench Press'
UNION ALL
SELECT 1, id, 3, '8-12', 2 FROM exercises WHERE name = 'Incline Barbell Bench Press'
UNION ALL
SELECT 1, id, 3, '10-12', 3 FROM exercises WHERE name = 'Dumbbell Shoulder Press (Seated)'
UNION ALL
SELECT 1, id, 3, '12-15', 4 FROM exercises WHERE name = 'Dumbbell Lateral Raise'
UNION ALL
SELECT 1, id, 3, '12-15', 5 FROM exercises WHERE name = 'Tricep Pushdown (Rope)';

-- Create today's workout log (like in your UI)
INSERT INTO workout_logs (user_id, workout_plan_id, date, status) VALUES
(1, 1, '2026-01-11', 'in_progress');

-- Add exercise logs (the actual workout being tracked)
INSERT INTO exercise_logs (workout_log_id, exercise_id, sets_completed, weight_kg, is_done)
SELECT 1, id, 3, 60, 0 FROM exercises WHERE name = 'Push Up (Standard)'
UNION ALL
SELECT 1, id, 3, 100, 0 FROM exercises WHERE name = 'Flat Barbell Bench Press'
UNION ALL
SELECT 1, id, 3, 100, 0 FROM exercises WHERE name = 'Incline Barbell Bench Press'
UNION ALL
SELECT 1, id, 3, 100, 0 FROM exercises WHERE name = 'Machine Chest Press'
UNION ALL
SELECT 1, id, 3, 100, 0 FROM exercises WHERE name = 'Pec Deck Machine';