select
	cl.full_nm as client_name,
	co.full_nm as coach_name
from fitness.clients cl
right join fitness.coaches co on cl.coach_id = co.coach_id;
