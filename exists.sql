-- Kлиенты, у которых есть тренер по бодибилдингу
SELECT 
    cl.full_nm AS client_name
FROM 
    fitness.clients cl
WHERE 
    EXISTS (
        SELECT 1 
        FROM fitness.coaches co 
        WHERE co.coach_id = cl.coach_id 
        AND co.specialization = 'Бодибилдинг'
    );