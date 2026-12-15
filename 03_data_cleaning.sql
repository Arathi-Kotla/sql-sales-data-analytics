-- Project: Sales Data Analytics
-- Author: Arathi Kotla
-- Step 3: Data Cleaning and Validation

-- 1. Check total records
SELECT 'Customers' AS table_name,
       COUNT(*) AS total_records
FROM customers
UNION ALL
SELECT 'Products', COUNT(*)
FROM products
UNION ALL
SELECT 'Sales', COUNT(*)
FROM sales;

-- 2. Check missing customer information
SELECT *
FROM customers
WHERE customer_name IS NULL
   OR city IS NULL
   OR region IS NULL;

-- 3. Check missing product information
SELECT *
FROM products
WHERE product_name IS NULL
   OR category IS NULL
   OR unit_price IS NULL;

-- 4. Check missing sales information
SELECT *
FROM sales
WHERE customer_id IS NULL
   OR product_id IS NULL
   OR sale_date IS NULL
   OR quantity IS NULL;

-- 5. Check duplicate transaction IDs
SELECT sale_id, COUNT(*) AS duplicate_count
FROM sales
GROUP BY sale_id
HAVING COUNT(*) > 1;

-- 6. Identify invalid product prices
SELECT *
FROM products
WHERE unit_price <= 0;

-- 7. Identify invalid sales quantities
SELECT *
FROM sales
WHERE quantity <= 0;

-- 8. Check unmatched customer records
SELECT s.*
FROM sales s
LEFT JOIN customers c
    ON s.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 9. Check unmatched product records
SELECT s.*
FROM sales s
LEFT JOIN products p
    ON s.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 10. Standardize customer text fields
UPDATE customers
SET customer_name = TRIM(customer_name),
    city = TRIM(city),
    region = TRIM(region);

-- 11. Standardize product text fields
UPDATE products
SET product_name = TRIM(product_name),
    category = TRIM(category);

-- 12. Final data validation
SELECT *
FROM sales
WHERE quantity > 0;
