-- Project: Sales Data Analytics
-- Author: Arathi Kotla
-- Database: PostgreSQL
-- Step 5: Advanced SQL Queries

-- 1. CTE: Calculate customer revenue
WITH customer_revenue AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(s.quantity * p.unit_price) AS revenue
    FROM customers c
    JOIN sales s ON c.customer_id = s.customer_id
    JOIN products p ON s.product_id = p.product_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM customer_revenue
ORDER BY revenue DESC;


-- 2. ROW_NUMBER: Rank customer transactions
SELECT
    customer_id,
    sale_id,
    sale_date,
    ROW_NUMBER() OVER (
        PARTITION BY customer_id
        ORDER BY sale_date, sale_id
    ) AS transaction_number
FROM sales;


-- 3. RANK: Rank products by revenue
WITH product_revenue AS (
    SELECT
        p.product_name,
        SUM(s.quantity * p.unit_price) AS revenue
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT *,
    RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM product_revenue;


-- 4. DENSE_RANK: Rank customers by spending
WITH customer_spending AS (
    SELECT
        c.customer_name,
        SUM(s.quantity * p.unit_price) AS total_spending
    FROM customers c
    JOIN sales s ON c.customer_id = s.customer_id
    JOIN products p ON s.product_id = p.product_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT *,
    DENSE_RANK() OVER (
        ORDER BY total_spending DESC
    ) AS customer_rank
FROM customer_spending;


-- 5. LAG: Compare previous month's revenue
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', s.sale_date) AS sales_month,
        SUM(s.quantity * p.unit_price) AS revenue
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    GROUP BY DATE_TRUNC('month', s.sale_date)
)
SELECT
    sales_month,
    revenue,
    LAG(revenue) OVER (
        ORDER BY sales_month
    ) AS previous_month_revenue
FROM monthly_sales;


-- 6. LEAD: Retrieve next transaction date
SELECT
    customer_id,
    sale_date,
    LEAD(sale_date) OVER (
        PARTITION BY customer_id
        ORDER BY sale_date, sale_id
    ) AS next_purchase_date
FROM sales;


-- 7. Running total of monthly revenue
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', s.sale_date) AS sales_month,
        SUM(s.quantity * p.unit_price) AS revenue
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    GROUP BY DATE_TRUNC('month', s.sale_date)
)
SELECT
    sales_month,
    revenue,
    SUM(revenue) OVER (
        ORDER BY sales_month
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_revenue
FROM monthly_sales;


-- 8. Customer segmentation using NTILE
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(s.quantity * p.unit_price) AS spending
    FROM customers c
    JOIN sales s ON c.customer_id = s.customer_id
    JOIN products p ON s.product_id = p.product_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT *,
    NTILE(4) OVER (
        ORDER BY spending DESC, customer_id
    ) AS customer_segment
FROM customer_spending;


-- 9. Products priced above average
SELECT product_name, unit_price
FROM products
WHERE unit_price > (
    SELECT AVG(unit_price)
    FROM products
);


-- 10. Month-over-month revenue growth
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', s.sale_date) AS sales_month,
        SUM(s.quantity * p.unit_price) AS revenue
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    GROUP BY DATE_TRUNC('month', s.sale_date)
),
revenue_comparison AS (
    SELECT *,
        LAG(revenue) OVER (
            ORDER BY sales_month
        ) AS previous_revenue
    FROM monthly_sales
)
SELECT
    sales_month,
    revenue,
    previous_revenue,
    ROUND(
        (revenue - previous_revenue) * 100.0
        / NULLIF(previous_revenue, 0), 2
    ) AS growth_percentage
FROM revenue_comparison
ORDER BY sales_month;
