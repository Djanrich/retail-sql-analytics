/*
File: 04_part_to_whole_analysis.sql
Purpose:
- Analyze how individual product categories contribute to total sales
- Quantify each category’s share of overall business revenue
- Identify dominant and minor contributors to total performance

Methodology:
- Sales are aggregated at the category level
- Overall sales are calculated using a window function across all categories
- Category contribution is expressed as a percentage of total sales

Interpretation Notes:
- Percentages represent proportional contribution, not growth or performance change
- Analysis is point-in-time and does not account for temporal trends
- Results are intended for comparative and distributional insights
*/
WITH  category_sales AS (
SELECT 
category,
SUM(sales_amount) AS total_sales
FROM fact_sales f
LEFT JOIN dim_products p
ON f.product_key = p.product_key
GROUP BY category)

SELECT 
category,
total_sales,
SUM(total_sales) OVER () overall_sales,
CONCAT(ROUND((CAST (total_sales AS FLOAT) / SUM(total_sales) OVER () ) * 100, 2), '%') AS percentage_of_total
FROM category_sales
ORDER BY total_sales DESC;
