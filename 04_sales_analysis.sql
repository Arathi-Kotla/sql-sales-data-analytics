-- Project: Sales Data Analytics
-- Author: Arathi Kotla
-- Database: PostgreSQL
-- Step 4: Sales Analysis and Business Insights

-- 1. Total sales revenue
SELECT ROUND(SUM(s.quantity * p.unit_price), 2)
       AS total_revenue
FROM sales s
JOIN products p
    ON s.product_id = p.product_id;

-- 2. Overall business KPIs
SELECT
    COUNT(s.sale_id) AS total_transactions,
    SUM(s.quantity) AS total_units_sold,
    COUNT(DISTINCT s.customer_id) AS total_customers,
    SUM(s.quantity * p.unit_price) AS total_revenue,
    ROUND(AVG(s.quantity * p.unit_price), 2)
        AS average_transaction_value
FROM sales s
JOIN products p
    ON s.product_id = p.product_id;

-- 3. Revenue by product
SELECT
    p.product_name,
    SUM(s.quantity) AS units_sold,
    SUM(s.quantity * p.unit_price) AS revenue
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC;

-- 4. Revenue by product category
SELECT
    p.category,
    SUM(s.quantity * p.unit_price) AS revenue
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- 5. Revenue by region
SELECT
    c.region,
    SUM(s.quantity * p.unit_price) AS revenue
FROM sales s
JOIN customers c
    ON s.customer_id = c.customer_id
JOIN products p
    ON s.product_id = p.product_id
GROUP BY c.region
ORDER BY revenue DESC;

-- 6. Monthly revenue trends
SELECT
    TO_CHAR(s.sale_date, 'YYYY-MM') AS sales_month,
    COUNT(s.sale_id) AS transactions,
    SUM(s.quantity * p.unit_price) AS revenue
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY TO_CHAR(s.sale_date, 'YYYY-MM')
ORDER BY sales_month;

-- 7. Top five customers by revenue
SELECT
    c.customer_name,
    SUM(s.quantity * p.unit_price) AS total_spending
FROM sales s
JOIN customers c
    ON s.customer_id = c.customer_id
JOIN products p
    ON s.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 5;

-- 8. Best-selling products by quantity
SELECT
    p.product_name,
    SUM(s.quantity) AS total_quantity
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity DESC;

-- 9. Customer purchase frequency
SELECT
    c.customer_name,
    COUNT(s.sale_id) AS purchase_count
FROM customers c
LEFT JOIN sales s
    ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY purchase_count DESC;

-- 10. Products with no sales
SELECT
    p.product_id,
    p.product_name
FROM products p
LEFT JOIN sales s
    ON p.product_id = s.product_id
WHERE s.sale_id IS NULL;
