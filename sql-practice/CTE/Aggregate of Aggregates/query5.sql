/*
You work at a retail company analyzing regional sales performance. For each region, calculate the total number of sales transactions and the total sales revenue. 
Then, across all regions, return only the regions whose total revenue exceeds the average total revenue across all regions. 
Output the region, total transaction count as total_transactions, and total revenue as total_revenue, ordered by total_revenue descending.
*/

WITH region_sales_results AS(
SELECT region, COUNT(sale_id) AS total_transactions, SUM(amount) AS total_revenue
FROM sales 
GROUP BY region)

SELECT * 
FROM region_sales_results
WHERE total_revenue > (SELECT AVG(total_revenue) FROM region_sales_results)
ORDER BY total_transactions, total_revenue DESC;


/*
The CTE-as-subquery filter pattern is well-applied here — aggregating in the CTE first, then filtering against AVG(total_revenue) in the outer query is exactly the right structure for an aggregate-of-aggregates problem.

One small issue to note: your ORDER BY clause has total_transactions listed before total_revenue DESC, which sorts primarily by transaction count ascending rather than purely by revenue descending as the problem specifies. 
It works here because the output is small, but on a larger dataset it would produce a different ordering than intended.
*/
