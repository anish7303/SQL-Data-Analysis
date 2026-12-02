
-- SQL Sales Data Analysis Project
-- Created by: Anish Kumar

-- 1. Create Sales Table
CREATE TABLE sales (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    product VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2),
    city VARCHAR(50)
);

-- 2. Insert Sample Data
INSERT INTO sales VALUES
(1, 'Rahul', 'Laptop', 'Electronics', 2, 50000, 'Delhi'),
(2, 'Amit', 'Mobile', 'Electronics', 3, 15000, 'Mumbai'),
(3, 'Priya', 'Chair', 'Furniture', 4, 2500, 'Delhi'),
(4, 'Neha', 'Table', 'Furniture', 2, 5000, 'Pune'),
(5, 'Rohit', 'Laptop', 'Electronics', 1, 50000, 'Mumbai'),
(6, 'Sneha', 'Mobile', 'Electronics', 2, 15000, 'Delhi'),
(7, 'Karan', 'Chair', 'Furniture', 3, 2500, 'Pune'),
(8, 'Anjali', 'Table', 'Furniture', 1, 5000, 'Mumbai');

-- 3. View All Records
SELECT * FROM sales;

-- 4. Calculate Total Revenue
SELECT SUM(quantity * price) AS total_revenue
FROM sales;

-- 5. Category-wise Revenue
SELECT category,
       SUM(quantity * price) AS revenue
FROM sales
GROUP BY category;

-- 6. Top Selling Products
SELECT product,
       SUM(quantity) AS total_quantity
FROM sales
GROUP BY product
ORDER BY total_quantity DESC;

-- 7. City-wise Sales
SELECT city,
       SUM(quantity * price) AS total_sales
FROM sales
GROUP BY city
ORDER BY total_sales DESC;

-- 8. Average Order Value
SELECT AVG(quantity * price) AS average_order_value
FROM sales;
