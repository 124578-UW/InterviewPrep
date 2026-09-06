/*
Every manager wants to know how their direct reports stack up against each other. 
For each pair of employees who share the same manager, find pairs where one employee's total sales amount is at least 2× the other employee's total sales amount. 
A "pair" should appear only once (use emp_id ordering to avoid duplicates: the employee with the lower emp_id comes first). 
Include only managers who have at least 3 direct reports with recorded sales. 
Return the manager's name, the two employees' names (as employee_1 and employee_2, where employee_1 has the lower emp_id), and their respective total sales amounts (as total_sales_1 and total_sales_2, where total_sales_1 corresponds to employee_1). 
Order results by the manager's name ascending, then total_sales_1 descending.
*/


WITH emp_sales AS (
    SELECT
        e.emp_id,
        e.name AS employee_name,
        e.manager_id,
        SUM(s.amount) AS total_sales
    FROM employees e
    JOIN sales s ON e.emp_id = s.emp_id
    GROUP BY e.emp_id, e.name, e.manager_id
),
qualified_managers AS (
    SELECT manager_id
    FROM emp_sales
    GROUP BY manager_id
    HAVING COUNT(*) >= 3
)
SELECT
    m.name        AS manager_name,
    e1.employee_name AS employee_1,
    e2.employee_name AS employee_2,
    e1.total_sales   AS total_sales_1,
    e2.total_sales   AS total_sales_2
FROM emp_sales e1
JOIN emp_sales e2
    ON e1.manager_id = e2.manager_id
    AND e1.emp_id < e2.emp_id
JOIN qualified_managers qm ON e1.manager_id = qm.manager_id
JOIN employees m ON e1.manager_id = m.emp_id
WHERE e1.total_sales >= 2 * e2.total_sales
   OR e2.total_sales >= 2 * e1.total_sales
ORDER BY manager_name ASC, total_sales_1 DESC;


-- Aggregate sales per employee first in a CTE, then filter to managers with ≥3 direct reports with sales using a second CTE. Self-join those aggregated results on shared manager_id with e1.emp_id < e2.emp_id to avoid duplicate pairs, then apply the 2× filter in WHERE.