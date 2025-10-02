-- Total quantity sold per city (using join)
SELECT c.city, SUM(s.quantity) AS total_quantity
FROM sales s
JOIN customers c ON s.customer_id = c.id
GROUP BY c.city;