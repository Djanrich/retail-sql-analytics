/*
File: 03_performance_analysis.sql
Purpose:
- Evaluate product performance over time at a yearly level
- Compare each product’s annual sales against its own historical average
- Assess Year-over-Year (YoY) changes to identify performance direction

Methodology:
- Sales are aggregated at a yearly grain using order_date
- Historical average represents the average annual sales across all years for each product
- YoY comparisons use the immediately preceding year as the baseline

Interpretation Notes:
- For the first year of each product, YoY comparison is not applicable
- Such cases are explicitly labeled as 'Baseline' rather than 'No Change'
- NULL differences indicate the absence of a prior period, not zero growth

Scope:
- Analysis focuses on performance benchmarking, not forecasting or trend smoothing
*/

---Analyze the yearly performance of products by comparing each product's sales to both it's average sales performance and the provious year's sales 
WITH yearly_product_sales AS (
SELECT 
YEAR(f.order_date) AS order_year,
p.product_name,
SUM(f.sales_amount) AS current_sales
FROM fact_sales f
LEFT JOIN dim_products p
ON f.product_key = p.product_key
WHERE f.order_date IS NOT NULL
GROUP BY 
YEAR(f.order_date),
p.product_name
)

SELECT 
order_year,
product_name,
current_sales,
AVG(current_sales) OVER (PARTITION BY product_name) AS average_sales,
current_sales - AVG(current_sales) OVER (PARTITION BY product_name) AS difference_in_average,
CASE WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) > 0 THEN 'Above Avg'
     WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) < 0 THEN 'Below Avg'
     ELSE 'Avg'
END avg_change,
---Year-Over-Year Analysis
LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) previous_yr_sales,
current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) AS diff_py,
CASE WHEN LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) IS NULL THEN 'Baseline'
WHEN current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) > 0 THEN 'Increase'
WHEN current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) < 0 THEN 'Decrease'
ELSE 'No Change'
END py_change
FROM yearly_product_sales
ORDER BY product_name, order_year;
