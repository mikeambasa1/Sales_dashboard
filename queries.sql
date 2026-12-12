-- Kwamba Data Labs | Demo shop sales dashboard | SQL queries
-- NOTE: all data is simulated for demonstration. It is not from a real business.
-- Tables: sales, products, customers

-- 1. Basics: total revenue, number of sales, average sale value
SELECT
  ROUND(SUM(quantity * unit_price), 0) AS total_revenue,
  COUNT(*)                              AS number_of_sales,
  ROUND(AVG(quantity * unit_price), 0)  AS average_sale_value
FROM sales;

-- 2. Revenue and profit by month
SELECT
  SUBSTR(s.sale_date, 1, 7)                                 AS month,
  ROUND(SUM(s.quantity * s.unit_price), 0)                  AS revenue,
  ROUND(SUM(s.quantity * (s.unit_price - p.unit_cost)), 0)  AS profit
FROM sales s
JOIN products p ON p.product_id = s.product_id
GROUP BY month
ORDER BY month;

-- 3. Top 5 products by revenue
SELECT
  p.product_name,
  SUM(s.quantity)                          AS units_sold,
  ROUND(SUM(s.quantity * s.unit_price), 0) AS revenue
FROM sales s
JOIN products p ON p.product_id = s.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 5;

-- 4. Revenue and profit margin by category
SELECT
  p.category,
  ROUND(SUM(s.quantity * s.unit_price), 0) AS revenue,
  ROUND(100.0 * SUM(s.quantity * (s.unit_price - p.unit_cost))
        / SUM(s.quantity * s.unit_price), 1) AS profit_margin_pct
FROM sales s
JOIN products p ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- 5. Branch comparison
SELECT
  branch,
  COUNT(*)                                 AS number_of_sales,
  ROUND(SUM(quantity * unit_price), 0)     AS revenue
FROM sales
GROUP BY branch
ORDER BY revenue DESC;

-- 6. Payment methods: share of revenue
SELECT
  payment_method,
  ROUND(SUM(quantity * unit_price), 0) AS revenue,
  ROUND(100.0 * SUM(quantity * unit_price)
        / (SELECT SUM(quantity * unit_price) FROM sales), 1) AS share_pct
FROM sales
GROUP BY payment_method
ORDER BY revenue DESC;

-- 7. Best 10 customers (uses a JOIN across two tables)
SELECT
  c.customer_name,
  c.town,
  COUNT(*)                                 AS purchases,
  ROUND(SUM(s.quantity * s.unit_price), 0) AS total_spent
FROM sales s
JOIN customers c ON c.customer_id = s.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 10;

-- 8. Month-on-month growth (CTE + window function)
WITH monthly AS (
  SELECT SUBSTR(sale_date, 1, 7) AS month,
         SUM(quantity * unit_price) AS revenue
  FROM sales
  GROUP BY month
)
SELECT
  month,
  ROUND(revenue, 0) AS revenue,
  ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
        / LAG(revenue) OVER (ORDER BY month), 1) AS growth_pct
FROM monthly
ORDER BY month;
