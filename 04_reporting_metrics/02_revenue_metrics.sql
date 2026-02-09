
/*
File: 02_revenue_metrics.sql
Metric: New Customers per Year

Purpose:
- Measure annual customer acquisition as a driver of revenue growth
- Provide context for changes in revenue trends over time

Methodology:
- Customers are grouped by the year of their create_date
- Each customer is counted once in the year they first entered the system

Interpretation Notes:
- create_year represents the cohort year in which customers were acquired
- This metric reflects customer growth, not customer spend
- Results complement revenue metrics by explaining potential demand expansion
*/
SELECT 
DATETRUNC(YEAR, create_date) AS create_year,
COUNT(customer_key) AS total_customers
FROM dim_customers
GROUP BY DATETRUNC(YEAR, create_date);
