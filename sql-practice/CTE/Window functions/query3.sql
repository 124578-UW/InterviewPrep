/*
A company wants to identify its most consistent top salespeople by region. For each region, rank employees by their total sales amount across all time. Then, for each employee who appears in the top 3 (by total sales) in at least 2 different regions, return their name, the number of regions where they rank in the top 3, and their overall total sales amount across all regions combined.

Write a query that returns one row per qualifying employee, with columns employee_name, regions_in_top3 (the count of regions where they rank top 3), and total_sales (their combined sales across all regions). Order results by regions_in_top3 descending, then total_sales descending.
*/




WITH regional_totals AS (
    SELECT
        emp_id,
        region,
        SUM(amount) AS region_sales
    FROM sales
    GROUP BY emp_id, region
),
ranked AS (
    SELECT
        emp_id,
        region,
        region_sales,
        DENSE_RANK() OVER (PARTITION BY region ORDER BY region_sales DESC) AS rnk
    FROM regional_totals
),
top3_per_region AS (
    SELECT
        emp_id,
        COUNT(DISTINCT region) AS regions_in_top3
    FROM ranked
    WHERE rnk <= 3
    GROUP BY emp_id
    HAVING COUNT(DISTINCT region) >= 2
),
global_totals AS (
    SELECT
        emp_id,
        SUM(amount) AS total_sales
    FROM sales
    GROUP BY emp_id
)
SELECT
    e.name AS employee_name,
    t.regions_in_top3,
    g.total_sales
FROM top3_per_region t
JOIN employees e ON e.emp_id = t.emp_id
JOIN global_totals g ON g.emp_id = t.emp_id
ORDER BY t.regions_in_top3 DESC, g.total_sales DESC;