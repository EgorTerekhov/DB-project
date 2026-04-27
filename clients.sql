CREATE TABLE if not exists fitness.clients (
    client_id NUMERIC PRIMARY KEY,
    full_nm VARCHAR(20) NOT NULL,
    phone VARCHAR(20),
    birth_date DATE NOT NULL,
    coach_id numeric,
	foreign key (coach_id) references fitness.coaches(coach_id)
);
