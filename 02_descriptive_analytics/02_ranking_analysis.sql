/*
File: 02_ranking_analysis.sql
Purpose:
- Identify top- and bottom-performing products by revenue
- Highlight leading and lagging subcategories
- Support comparative analysis across products and product groups

Notes:
- Rankings are based on total revenue
- TOP-N logic is used for simplicity and clarity
- Results are point-in-time and not trend-based
*/
---Top 5 products by revenue
SELECT TOP 5
    p.product_key,
    p.product_name,
    SUM(f.sales_amount) AS total_revenue
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.product_key, p.product_name
ORDER BY total_revenue DESC;
---Bottom 5 products by revenue
SELECT TOP 5
    p.product_key,
    p.product_name,
    SUM(f.sales_amount) AS total_revenue
FROM fact_sales f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.product_key, p.product_name
ORDER BY total_revenue ASC;

---Top subcategories by revenue
SELECT TOP 5
    subcategory,
    SUM(sales_amount) AS Total_revenue
FROM fact_sales
LEFT JOIN dim_products
    ON fact_sales.product_key = dim_products.product_key
GROUP BY subcategory
ORDER BY Total_revenue DESC;
