/*
Each employee can appear in the sales table multiple times. First, find the total sales amount per employee. Then, using those per-employee totals, return the average total sales amount across all employees. 
Return a single column called avg_total_sales, rounded to two decimal places.
*/


WITH sales_total AS(

SELECT SUM(s.amount) AS total_sales
FROM employees e JOIN sales s
ON e.emp_id = s.emp_id
GROUP BY e.emp_id 
)

SELECT ROUND(AVG(total_sales), 2) AS avg_total_sales 
FROM sales_total;

/*
Clean work — the CTE as subquery pattern is exactly right here. You computed per-employee totals in the CTE with GROUP BY e.emp_id, then passed those into AVG() in the outer query. 
One small note: the JOIN to employees isn't strictly necessary since emp_id already lives on sales — but it doesn't affect correctness, just a minor efficiency detail worth knowing for interviews.
*/

