-- типы оборудования, где болше 3 тренажеров, у которых последнее обслуживвание было более 30 дней назад
SELECT 
    type,
    COUNT(*) AS machines_number,
    AVG(CURRENT_DATE - last_maintenance)::integer AS days_since_maint
FROM 
    fitness.equipment
GROUP BY
    type
HAVING
    AVG(CURRENT_DATE - last_maintenance) > 30
    AND COUNT(*) > 3
ORDER BY
    days_since_maint DESC;