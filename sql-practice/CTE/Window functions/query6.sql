/*
The sales team wants to understand how each employee's sales are trending over time. 
For each employee, calculate their total sales amount per month, then use LAG to bring in the previous month's total alongside the current month's total. 
Return emp_id, sale_month (formatted as YYYY-MM), monthly_total, and prev_month_total (NULL if there is no prior month), ordered by emp_id and sale_month.
*/

WITH monthly_sales AS(

SELECT 
emp_id,
SUM(amount) AS monthly_total,
strftime('%Y-%m', sale_date) AS sale_month
FROM sales
GROUP BY strftime('%Y-%m', sale_date), emp_id
)

SELECT 
   emp_id, 
   sale_month, 
   monthly_total, 
   LAG(monthly_total) OVER(PARTITION BY emp_id) AS prev_month_total
FROM 
   monthly_sales
ORDER BY 
   emp_id, sale_month;


/*
The query is clean and well-structured. Your CTE handles the aggregation neatly, and the PARTITION BY emp_id in the LAG window is exactly right — it ensures the lag resets per employee rather than running across all employees. 
One small note: the default LAG offset is 1 and default fill is NULL, so your implicit usage is fine, but in an interview you might explicitly write LAG(monthly_total, 1, NULL) to signal you know the signature. 
The ORDER BY in your final SELECT correctly satisfies the output requirement, though adding ORDER BY sale_month inside the OVER() clause would make the window's ordering self-documenting and explicit.
*/
