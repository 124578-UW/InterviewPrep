/*
A company wants to understand typical sales activity across its regions. Each region logs individual sales transactions in the sales table. Your task is to find the average number of sales transactions per region — in other words, first count how many sales each region has, then find the average of those counts.

Return a single column avg_sales_per_region (rounded to 2 decimal places).
*/


WITH region_total_sale AS(
SELECT COUNT(sale_id) AS sale_total
FROM sales 
GROUP BY region)

SELECT ROUND(AVG(sale_total),2) as avg_sales_per_region
FROM region_total_sale;

/*
Clean two-step aggregate-of-aggregates pattern — CTE to get per-region counts, then AVG() over those counts in the outer query. The ROUND(..., 2) and column alias are exactly right. 
One minor note: if any region had *only* NULL sale_id values, COUNT(sale_id) would return 0 for that region rather than excluding it, which is actually the safer behavior here. Solid solve.
*/
