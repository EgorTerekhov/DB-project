select specialization, coach_id, full_nm
from fitness.coaches
where specialization = 'Фитнес'
order by full_nm desc
