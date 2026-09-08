/*
Within each region, rank employees by their total sales amount from highest to lowest. Assign each employee a rank using DENSE_RANK(), so that ties share a rank and no ranks are skipped.
Return only the employees who rank 1st in their region, with output columns region, emp_id, total_sales, and region_rank, ordered by region.
*/

WITH ranked AS (
  SELECT
    region,
    emp_id,
    SUM(amount) AS total_sales,
    DENSE_RANK() OVER (PARTITION BY region ORDER BY SUM(amount) DESC) AS region_rank
  FROM sales
  GROUP BY region, emp_id
)
SELECT region, emp_id, total_sales, region_rank
FROM ranked
WHERE region_rank = 1
ORDER BY region;