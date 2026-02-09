/*
File: 01_product_kpis.sql
Metric: Product Performance Segment

Purpose:
Classify each product based on its total revenue contribution to help 
identify high-performing, stable, and underperforming products.

Methodology:
- Revenue is aggregated at the product level using SUM(sales_amount).
- Products are then assigned to performance tiers based on predefined thresholds.

Segmentation Rules:
- High   : total sales greater than 50,000
- Medium : total sales between 25,000 and 50,000
- Low    : total sales below 25,000

Interpretation Notes:
- Each row represents one product.
- Thresholds are business-defined and can be adjusted depending on strategy.
- This metric supports prioritization, investment decisions, and performance monitoring.
*/
---Total Revenue per Product
SELECT 
p.product_name,
SUM(f.sales_amount) AS total_sale
FROM dim_products p
JOIN fact_sales f
ON p.product_key = f.product_key 
WHERE quantity IS NOT NULL
GROUP BY 
product_name

----Total Orders per Product
SELECT 
p.product_name,
COUNT(DISTINCT f.order_number) AS total_order
FROM dim_products p
JOIN fact_sales f
ON p.product_key = f.product_key 
WHERE quantity IS NOT NULL
GROUP BY 
product_name

--Average Selling Price (ASP) Per Product
SELECT 
p.product_key,
p.product_name,
SUM(f.sales_amount) AS total_sales,
sum(quantity) AS total_quantity,
SUM(f.sales_amount)*1 / NULLIF(SUM(f.quantity), 0) AS avg_selling_price
FROM fact_sales f
JOIN dim_products P
ON f.product_key = p.product_key
GROUP BY 
p.product_key,
p.product_name

---Product Performance Segment 
SELECT 
f.product_key,
SUM(f.sales_amount) AS total_sales,
CASE WHEN SUM(f.sales_amount) > 50000 THEN 'High'
     WHEN SUM(f.sales_amount) BETWEEN 25000 AND 50000 THEN 'Medium'
     ELSE 'Low'
END AS Product_segment 
FROM fact_sales f
GROUP BY 
f.product_key

