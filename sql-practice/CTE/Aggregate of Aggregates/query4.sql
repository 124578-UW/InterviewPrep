/*
Each employee can make multiple sales. You want to understand how sales activity varies across departments, specifically focusing on total sales volume per employee. For each department, calculate the average total sales amount across all employees in that department who have made at least one sale. Return the department name and the average employee sales total, rounded to 2 decimal places, ordered by that average descending.

Output columns: department_name, avg_employee_sales
Order by: avg_employee_sales descending
*/

WITH sales_total AS(
SELECT SUM(s.amount) AS total_sales, d.name
FROM departments d JOIN employees e 
ON d.dept_id = e.dept_id
JOIN sales s on s.emp_id = e.emp_id
GROUP BY d.dept_id, e.emp_id)

SELECT name AS department_name, ROUND(AVG(total_sales),2) as avg_employee_sales
FROM sales_total
GROUP BY name 
ORDER BY avg_employee_sales DESC;


/*
Your two-level aggregation is spot on: sum per (dept_id, emp_id) in the CTE, then AVG over those per-department totals in the outer query. The join structure naturally filters to employees with at least one sale (inner join eliminates zero-sale employees), satisfying that constraint without an explicit HAVING or WHERE. 
One subtle note: grouping the CTE by d.name instead of d.dept_id could cause a collision if two departments share a name — safer to group by dept_id and carry the name through.
*/
