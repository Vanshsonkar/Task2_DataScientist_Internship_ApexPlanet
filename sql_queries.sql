-- Task 2 SQL queries
-- table: sales (one row per order line item, from the cleaned dataset)
-- ran these against a local SQLite copy of cleaned_dataset.csv

-- Q1: top 5 products by revenue
SELECT product_name, ROUND(SUM(revenue), 2) AS total_revenue, COUNT(*) AS orders
FROM sales
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 5;

-- Q2: monthly revenue trend
SELECT order_year_month, ROUND(SUM(revenue), 2) AS monthly_revenue, COUNT(DISTINCT order_id) AS orders
FROM sales
GROUP BY order_year_month
ORDER BY order_year_month;

-- Q3: revenue + AOV by region
SELECT region, ROUND(SUM(revenue), 2) AS total_revenue, COUNT(*) AS line_items,
       ROUND(AVG(revenue), 2) AS avg_order_value
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;

-- Q4: does one sales channel have a noticeably higher AOV than the others?
SELECT sales_channel, ROUND(AVG(revenue), 2) AS avg_revenue_per_line,
       ROUND(SUM(revenue), 2) AS total_revenue, COUNT(*) AS line_items
FROM sales
GROUP BY sales_channel
ORDER BY total_revenue DESC;

-- Q5: category performance broken down by age group
-- (had to fix this one - first attempt grouped by category only and lost the age dimension)
SELECT age_group, product_category, ROUND(SUM(revenue), 2) AS revenue
FROM sales
GROUP BY age_group, product_category
ORDER BY age_group, revenue DESC;

-- Q6: is discounting actually driving revenue, or is it something else?
SELECT product_category,
       ROUND(AVG(discount_pct), 2) AS avg_discount_pct,
       ROUND(SUM(revenue), 2) AS total_revenue,
       ROUND(AVG(revenue), 2) AS avg_revenue_per_line
FROM sales
GROUP BY product_category
ORDER BY total_revenue DESC;

-- Q7: payment method breakdown + % share of total orders
SELECT payment_method, COUNT(*) AS line_items,
       ROUND(SUM(revenue), 2) AS total_revenue,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM sales), 1) AS pct_of_orders
FROM sales
GROUP BY payment_method
ORDER BY total_revenue DESC;
