-- Write a SQL query using a self join to find all pairs of employees who work in the same department.

SELECT 
    e1.employee_name,
    e2.employee_name,
    e1.department
FROM employees e1
JOIN employees e2
    ON e1.department = e2.department
WHERE e1.employee_id < e2.employee_id;

