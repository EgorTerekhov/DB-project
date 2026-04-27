-- Самый новый тренажер
SELECT 
    name,
    date_of_purchase
FROM 
    fitness.equipment
WHERE
    date_of_purchase = (SELECT MAX(date_of_purchase) FROM fitness.equipment);