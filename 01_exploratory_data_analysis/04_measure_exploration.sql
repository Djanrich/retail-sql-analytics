/*
File: 04_measure_exploration.sql
Purpose:
- Establish baseline business KPIs from transactional sales data
- Validate overall scale of sales, orders, products, and customers
- Provide reference metrics for subsequent analytical steps

Notes:
- All metrics are calculated at the global level
- Defensive calculations are used to prevent divide-by-zero errors
- No segmentation or time-based analysis is performed in this file
*/
-- Measures Exploration
-- Objective: Establish baseline business KPIs from sales data

-- Total Sales
SELECT 
    SUM(sales_amount) AS total_sales
FROM fact_sales;

-- Total Items Sold (Units)
SELECT 
    SUM(quantity) AS total_items_sold
FROM fact_sales;

-- Average Selling Price per Unit
SELECT 
    SUM(sales_amount) / NULLIF(SUM(quantity), 0) AS avg_selling_price
FROM fact_sales;

-- Total Number of Orders
SELECT 
    COUNT(DISTINCT order_number) AS total_orders
FROM fact_sales;

-- Total Number of Products
SELECT 
    COUNT(*) AS total_products
FROM dim_products;

-- Total Customers in System
SELECT 
    COUNT(*) AS total_customers
FROM dim_customers;

-- Total Customers Who Placed at Least One Order
SELECT 
    COUNT(DISTINCT customer_key) AS active_customers
FROM fact_sales;
