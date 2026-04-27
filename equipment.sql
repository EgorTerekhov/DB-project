CREATE TABLE if not exists fitness.equipment (
    equipment_id NUMERIC,
    name VARCHAR(40) NOT NULL,
    type VARCHAR(40),
    last_maintenance DATE,
    date_of_purchase DATE,
    replacement_date DATE,
    place_id numeric,
    PRIMARY KEY (equipment_id, date_of_purchase),
    foreign key (place_id) references fitness.workout_place(place_id),
    check (date_of_purchase < replacement_date and last_maintenance > date_of_purchase)
);