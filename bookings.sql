CREATE TABLE if not exists fitness.bookings (
	booking_id numeric,
	workout_id numeric,
	foreign key(workout_id) references fitness.workouts(workout_id),
	primary key(booking_id, workout_id)
);
