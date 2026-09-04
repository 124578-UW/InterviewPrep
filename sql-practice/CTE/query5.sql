/*
You work at a retail company and need to identify high-performing sales employees. Using a CTE, calculate each employee's total sales amount. Then, in the outer query, return only the employees whose total sales exceed the average total sales across all employees in their same department — using a correlated subquery to compute that department average.

Return the employee's name, their department name, and their total sales amount, ordered by total sales descending.

Expected output columns: employee_name, department_name, total_sales
Order by: total_sales DESC
*/

WITH total_sales_results AS (
    SELECT
        e.emp_id,
        e.name        AS employee_name,
        d.dept_id,
        d.name        AS department_name,
        SUM(s.amount) AS total_sales
    FROM sales s
    JOIN employees e ON s.emp_id = e.emp_id
    JOIN departments d ON e.dept_id = d.dept_id
    GROUP BY e.emp_id, e.name, d.dept_id, d.name
)
SELECT
    employee_name,
    department_name,
    total_sales
FROM total_sales_results t
WHERE total_sales > (
    SELECT AVG(total_sales)
    FROM total_sales_results
    WHERE dept_id = t.dept_id   -- correlation: scoped to same department
)
ORDER BY total_sales DESC;