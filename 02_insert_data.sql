-- Project: Sales Data Analytics
-- Author: Arathi Kotla
-- Step 2: Insert synthetic sample data

-- Insert customer records
INSERT INTO customers
(customer_id, customer_name, city, region)
VALUES
(1, 'John Smith', 'Columbus', 'Midwest'),
(2, 'Sarah Johnson', 'New York', 'East'),
(3, 'Michael Brown', 'Dallas', 'South'),
(4, 'Emily Davis', 'Seattle', 'West'),
(5, 'David Wilson', 'Chicago', 'Midwest'),
(6, 'Jessica Miller', 'Atlanta', 'South'),
(7, 'Daniel Taylor', 'Boston', 'East'),
(8, 'Olivia Anderson', 'Denver', 'West');

-- Insert product records
INSERT INTO products
(product_id, product_name, category, unit_price)
VALUES
(101, 'Laptop', 'Electronics', 850.00),
(102, 'Monitor', 'Electronics', 250.00),
(103, 'Keyboard', 'Accessories', 45.00),
(104, 'Mouse', 'Accessories', 25.00),
(105, 'Office Chair', 'Furniture', 180.00),
(106, 'Office Desk', 'Furniture', 320.00);

-- Insert sales transactions
INSERT INTO sales
(sale_id, customer_id, product_id, sale_date, quantity)
VALUES
(1001, 1, 101, '2026-01-05', 2),
(1002, 2, 102, '2026-01-10', 3),
(1003, 3, 103, '2026-01-15', 5),
(1004, 4, 104, '2026-01-20', 4),
(1005, 5, 105, '2026-02-02', 2),
(1006, 6, 106, '2026-02-08', 1),
(1007, 7, 101, '2026-02-14', 1),
(1008, 8, 102, '2026-02-21', 2),
(1009, 1, 103, '2026-03-01', 6),
(1010, 2, 105, '2026-03-07', 3),
(1011, 3, 106, '2026-03-12', 2),
(1012, 4, 101, '2026-03-18', 2),
(1013, 5, 104, '2026-04-03', 8),
(1014, 6, 102, '2026-04-10', 4),
(1015, 7, 106, '2026-04-15', 2),
(1016, 8, 105, '2026-04-22', 3),
(1017, 1, 102, '2026-05-05', 2),
(1018, 3, 101, '2026-05-12', 1),
(1019, 5, 103, '2026-05-18', 10),
(1020, 6, 104, '2026-05-25', 5);
