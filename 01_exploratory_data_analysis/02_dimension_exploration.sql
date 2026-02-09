/*
File: 02_dimension_exploration.sql
Purpose:
- Explore key dimensional attributes used in analysis
- Understand customer distribution by geography
- Evaluate product catalog structure across categories and subcategories

Notes:
- All queries are descriptive and non-transformational
- Results are used to validate dimension coverage and cardinality
- No fact-table metrics are calculated in this file
*/

SELECT
    country,
    COUNT(DISTINCT customer_key) AS customer_count
FROM dim_customers
GROUP BY country
ORDER BY customer_count DESC;
-- Objective: Evaluate product count by category and subcategory

SELECT
    category,
    subcategory,
    COUNT(DISTINCT product_key) AS product_count
FROM dim_products
GROUP BY category, subcategory
ORDER BY product_count DESC;

