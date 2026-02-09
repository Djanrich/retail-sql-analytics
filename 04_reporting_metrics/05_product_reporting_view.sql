/*
View: dbo.report_products
Purpose: Product Performance & Commercial Reporting Layer

Description:
This view aggregates transactional sales records into a product-level
dataset designed to support reporting, merchandising analysis,
and executive performance monitoring.

Grain:
One row per product.

Data Included:
- Product attributes (name, category, subcategory, cost)
- Sales performance
- Customer reach
- Product lifecycle behavior
- Recency metrics
- Revenue efficiency indicators

Key Metrics:
- total_orders         → number of distinct orders containing the product
- total_customers      → number of unique customers who purchased the product
- total_sales          → lifetime revenue generated
- total_quantity       → total units sold
- lifespan             → months between first and most recent sale
- last_order_date      → most recent transaction date
- recency_in_months    → months since the last sale
- avg_selling_price    → average unit selling price
- avg_order_revenue    → total_sales / total_orders
- avg_monthly_revenue  → total_sales / lifespan

Segmentation Logic:
Products are categorized by lifetime revenue contribution:
    Low-Performer  → total_sales < 10,000
    Mid-Range      → total_sales between 10,000 and 50,000
    High-Performer → total_sales > 50,000

Usage Notes:
This view is intended as a ready-to-use foundation for:
- product dashboards
- assortment optimization
- performance benchmarking
- lifecycle monitoring
- sales strategy discussions

Thresholds and definitions can be tuned according to business goals.
*/

CREATE VIEW dbo.report_products AS 
WITH base_query AS (
SELECT
f.order_number,
f.customer_key,
f.sales_amount,
f.quantity,
p.product_key,
p.product_name,
f.order_date,
p.category,
p.subcategory,
p.cost
FROM fact_sales f
LEFT JOIN dim_products p
ON f.product_key = p.product_key
WHERE product_name IS NOT NULL
),

product_aggregation AS (
SELECT 
product_key,
product_name,
category,
subcategory,
cost,
DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS lifespan,
MAX(order_date) AS last_order_date,
COUNT(DISTINCT order_number) AS total_orders,
COUNT(DISTINCT customer_key) AS total_customers,
SUM(sales_amount) AS total_sales,
SUM(quantity) AS total_quantity,
ROUND(AVG(CAST(sales_amount AS FLOAT) / NULLIF(quantity, 0)),1) AS avg_selling_price
FROM base_query
GROUP BY 
product_key,
product_name,
category,
subcategory,
cost
)

---Final Query: combines all prodct results into one output 
SELECT  
product_key,
product_name,
category,
subcategory,
cost,
last_order_date,
DATEDIFF(MONTH, last_order_date, GETDATE()) AS recency_in_months,
CASE 
     WHEN total_sales < 10000 THEN 'Low-Performer'
     WHEN total_sales BETWEEN 10000 AND 50000 THEN 'Mid-Range'
     ELSE 'High-Performer'
END AS product_segments,
lifespan,
total_orders,
total_sales,
total_customers,
total_quantity,
avg_selling_price,
--Average Order Revenue
CASE WHEN total_orders = 0 THEN 0
     ELSE total_sales/ total_orders 
END AS avg_order_revenue,
--Average Monthly Revenue
CASE WHEN lifespan = 0 THEN total_sales
     ELSE total_sales / lifespan 
END AS avg_monthly_revenue
FROM product_aggregation