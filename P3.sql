SELECT t.order_id, avg(t.quantity) AS avg_quantity
FROM (SELECT * From order_details od where od.quantity >10) as t
group by t.order_id 


