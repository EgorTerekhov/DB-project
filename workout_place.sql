CREATE TABLE if not exists fitness.workout_place (
    place_id NUMERIC PRIMARY KEY,
    adress VARCHAR(50) NOT NULL,
    subscription_id numeric,
    foreign key (subscription_id) references fitness.subscriptions(subscription_id)
);