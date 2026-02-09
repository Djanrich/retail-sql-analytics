/*
File: 02_cumulative_analysis.sql
Purpose:
- Analyze cumulative business performance over time
- Track running total sales to understand growth progression
- Smooth period-level price signals using a moving average

Methodology:
- Metrics are aggregated at a yearly grain using order_date
- Cumulative values are calculated with explicit window frames
- Average selling price is derived from transactional data

Notes:
- Window functions use ROWS-based frames to ensure deterministic accumulation
- Analysis focuses on long-term growth trends, not seasonality or forecasting
- Logic is written to remain valid if multiple rows per period exist
*/
---Calcultate the total Sales per year and the running total of sales over time 
SELECT 
order_date,
total_sales,
SUM(total_sales) OVER (ORDER BY order_date) AS running_total_sales 
FROM 
(
SELECT 
DATETRUNC(YEAR, order_date) AS order_date,
SUM(sales_amount) AS total_sales
FROM fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(YEAR, order_date)
) t

---Calcultate the total Sales per Month and the running total of sales & moving average price over time 
SELECT 
order_date,
total_sales,
SUM(total_sales) OVER (
    ORDER BY order_date
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS running_toal_sales,
AVG(avg_selling_price) OVER (
    ORDER BY order_date
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS moving_average_price

FROM 
(
SELECT 
DATETRUNC(YEAR, order_date) AS order_date,
SUM(sales_amount) AS total_sales,
AVG(price) AS avg_selling_price
FROM fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(YEAR, order_date)
) t
