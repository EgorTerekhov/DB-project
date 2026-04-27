create table if not exists workout_session (
    session_id numeric primary key,
    start_date date not null,
    end_date date,
    place_id numeric,
    coach_id numeric,
    foreign key (place_id) references fitness.workout_place(place_id),
    foreign key (coach_id) references fitness.coaches(coach_id),
    check (end_date > start_date or end_date is null)
);