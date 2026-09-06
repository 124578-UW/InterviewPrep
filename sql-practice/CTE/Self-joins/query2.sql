-- Using a self join, return every employee who has a manager.

SELECT 
    e1.employee_name,
    e2.employee_name AS manager_name
FROM employees e1
JOIN employees e2
    ON e1.manager_id = e2.employee_id;


-- ON e1.manager_id = e2.employee_id 
/*
Take an employee from e1. Look at their manager_id. Find the row in e2 whose employee_id equals that manager ID
*/ 

