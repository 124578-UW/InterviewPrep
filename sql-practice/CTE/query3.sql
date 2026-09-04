/*
Using the employees table, write a query to find each employee's name, salary, and their department's average salary. 
First, use a CTE to calculate the average salary for each department, then join it back to employees to return only the employees who earn more than their own department's average. 
Return name, salary, and dept_avg_salary (rounded to 2 decimal places), ordered by dept_id ascending, then salary descending.
*/

WITH dept_avg AS(
SELECT ROUND(AVG(salary), 2) AS dept_avg_salary, d.dept_id
FROM employees e JOIN departments d
ON e.dept_id = d.dept_id
GROUP BY d.dept_id
)

SELECT e.name, e.dept_id, e.salary, da.dept_avg_salary
FROM employees e JOIN dept_avg da
ON e.dept_id = da.dept_id 
WHERE e.salary > da.dept_avg_salary
ORDER BY e.dept_id ASC, e.salary DESC;

-- my explanation

/* 
The CTE returns records with the average salary of with respect to each department, along with their dept_id. The final query returns the employee name, department id, their salary, and the average departments salary, and the where filter which filters employees with salary higher than the average department salary. 
*/ 