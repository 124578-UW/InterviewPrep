/*
A company wants to identify high earners in each department. Using a CTE, calculate the average salary for each department. Then, in the main query, return each employee's name, salary, and their department's name — but only for employees whose salary is above their department's average.

Return the results ordered by salary descending.

Expected output columns: employee_name, salary, department_name
*/

WITH avg_dept_salary AS (
SELECT d.name, d.dept_id, AVG(e.salary) as dept_avg_salary
FROM departments d JOIN employees e 
ON d.dept_id = e.dept_id 
GROUP BY e.dept_id, d.name
)

SELECT e.name AS employee_name, e.salary, a.name AS department_name 
FROM employees e JOIN avg_dept_salary a
ON a.dept_id = e.dept_id 
WHERE e.salary > a.dept_avg_salary
ORDER BY salary DESC;


--This query is pretty similar to query3