WITH TemporalTable AS (
    SELECT *
    FROM order_details od
    WHERE od.quantity >10
)
SELECT order_id, avg(quantity) AS avg_quantity
FROM TemporalTable
GROUP BY order_id;