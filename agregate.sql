SELECT 
    name,
    type,
    last_maintenance,
    (DATE '1970-01-01' + AVG(EXTRACT(EPOCH FROM last_maintenance)) 
        OVER (PARTITION BY type) * INTERVAL '1 second')::date AS avg_maintenance_date
FROM
    fitness.equipment;