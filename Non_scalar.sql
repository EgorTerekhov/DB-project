--люди, у которых тренер кроссфитчик
SELECT 
    c.full_nm
FROM 
    fitness.clients c
JOIN 
    fitness.coaches s ON c.coach_id = s.coach_id
WHERE 
    s.coach_id IN (
        SELECT coach_id 
        FROM fitness.coaches 
        WHERE specialization = 'Кроссфит'
    )
ORDER BY
    c.full_nm;