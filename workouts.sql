CREATE TABLE if not exists fitness.workouts (
    workout_id NUMERIC PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    coach_id NUMERIC,
    member_cnt numeric check (member_cnt > 0),
    FOREIGN KEY (coach_id) REFERENCES fitness.coaches(coach_id)
);