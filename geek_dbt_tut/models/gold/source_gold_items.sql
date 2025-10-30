WITH dedup_cte as 
(
SELECT
    *,
    -- to dedup we use row_number
    ROW_NUMBER() OVER (PARTITION BY id ORDER BY updateDate DESC) AS dedup_id
FROM
    {{ source('source', 'items') }}

)
SELECT  
    id,
    name,
    category,
    updateDate
FROM
    dedup_cte
WHERE 
    dedup_id = 1
