-- Create index for faster joins
DROP INDEX IF EXISTS idx_sales_customer;
CREATE INDEX idx_sales_customer ON sales(customer_id);

-- Use window function to get running total quantity per city ordered by sales_date
SELECT city, sales_date, quantity,
       SUM(quantity) OVER (PARTITION BY city ORDER BY sales_date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM (
  SELECT c.city, s.sales_date, s.quantity
  FROM sales s
  JOIN customers c ON s.customer_id = c.id
) sub;
