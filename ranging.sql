SELECT 
    type,
    cost,
    ROW_NUMBER() OVER (ORDER BY cost DESC) AS row_num,
    RANK() OVER (ORDER BY cost DESC) AS rank,
    DENSE_RANK() OVER (ORDER BY cost DESC) AS dense_rank
FROM 
    fitness.subscriptions