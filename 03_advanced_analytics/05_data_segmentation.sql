/*
File: 05_data_segmentation.sql
Purpose:
- Segment customers based on tenure and total spending behavior
- Classify customers into value-based groups for analysis and reporting

Segmentation Logic:
- VIP: Customers with at least 12 months of purchase history and total spending greater than 5000
- Regular: Customers with at least 12 months of purchase history and total spending of 5000 or less
- New: Customers with less than 12 months of purchase history

Methodology:
- Customer lifespan is calculated as the elapsed months between first and last order dates
- Total spending is derived from aggregated sales_amount per customer
- Final output summarizes the number of customers in each segment

Interpretation Notes:
- Lifespan reflects elapsed time, not continuous engagement
- Segmentation thresholds are business-defined and static
- Results support descriptive segmentation, not predictive modeling
*/

WITH customer_spending AS (
SELECT
c.customer_key,
SUM(f.sales_amount) AS total_spending,
MIN(order_date) AS first_order,
MAX(order_date) AS last_order,
DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS lifespan
FROM fact_sales f
LEFT JOIN dim_customers c
ON f.customer_key = c.customer_key
GROUP BY c.customer_key
)
SELECT 
customer_segment,
COUNT(customer_key) AS total_customers
FROM (
    SELECT 
    customer_key,
    CASE WHEN lifespan >= 12 AND total_spending > 5000 THEN 'VIP'
         WHEN lifespan >= 12 AND total_spending <= 5000 THEN 'Regular'
         ELSE 'New'
    END customer_segment
    FROM customer_spending ) t
GROUP BY customer_segment
ORDER BY total_customers DESC