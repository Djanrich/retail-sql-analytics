/*
File: 01_magnitude_analysis.sql
Purpose:
- Quantify absolute business performance across key dimensions
- Measure total revenue and volume by category, customer, and geography
- Identify where sales and demand are most concentrated

Notes:
- Analysis focuses on absolute values (not rankings or trends)
- Metrics include revenue and units sold
- Results provide baseline scale before comparative analysis
*/
SELECT category, SUM(sales_amount) AS total_revenue
FROM fact_sales
JOIN dim_products
ON fact_sales.product_key = dim_products.product_key
GROUP BY category;

---revenue contribution by category
SELECT
    category,
    SUM(sales_amount) AS total_revenue,
    SUM(sales_amount) * 1.0 / 
        (SELECT SUM(sales_amount) FROM fact_sales) AS revenue_share
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY category
ORDER BY total_revenue DESC;
---Total revenue by customer
SELECT 
    c.customer_key,
    c.first_name,
    c.last_name,
    SUM(f.sales_amount) AS Total_revenue
FROM fact_sales f
LEFT JOIN dim_customers c
    ON c.customer_key = f.customer_key 
GROUP BY 
    c.customer_key,
    c.first_name,
    c.last_name
ORDER BY Total_revenue DESC;

---Distribution of sold items by country
SELECT 
    c.country,
    SUM(f.quantity) AS Total_sold_items
FROM fact_sales f
LEFT JOIN dim_customers c
    ON c.customer_key = f.customer_key 
GROUP BY c.country
ORDER BY Total_sold_items DESC;

