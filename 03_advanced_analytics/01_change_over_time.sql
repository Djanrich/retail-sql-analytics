/*
File: 01_change_over_time.sql
Purpose:
- Analyze how key business metrics evolve over time
- Track annual trends in revenue, customer activity, and sales volume
- Provide a time-based view of overall business performance

Notes:
- Analysis is performed at a yearly granularity using order_date
- Metrics include total sales, distinct customers, and total quantity sold
- Results are intended for trend analysis, not seasonality or forecasting
*/
SELECT 
YEAR(order_date) AS order_year,
SUM(Sales_amount) AS Total_sales,
COUNT(DISTINCT customer_key) AS Total_customers,
SUM(quantity) AS Total_quanity 
FROM fact_sales
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date)
ORDER BY YEAR(order_date);
