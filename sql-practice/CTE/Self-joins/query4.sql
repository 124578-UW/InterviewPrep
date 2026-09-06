/*
Every employee row in the employees table has a manager_id column that points to another employee's emp_id.
Join the employees table to itself so that each row pairs an employee with their manager's name. 
Return the columns employee_name and manager_name, filtering out any employees who have no manager, and order the results by employee_name ascending.
*/


SELECT 
   e1.name AS employee_name, e2.name AS manager_name 
FROM
   employees e1
JOIN 
   employees e2 
ON 
   e1.manager_id = e2.emp_id 
WHERE 
   e1.manager_id IS NOT NULL 
ORDER BY 
   employee_name, manager_name;


/*The self-join technique is spot-on — aliasing employees twice and linking e1.manager_id = e2.emp_id is exactly the right pattern.
 The WHERE e1.manager_id IS NOT NULL filter cleanly excludes top-level employees with no manager (though with an INNER JOIN, the NULL rows would already be excluded automatically — your filter is a good defensive habit). 
 One minor note: ORDER BY employee_name, manager_name adds a secondary sort that wasn't required, but it's harmless and arguably more deterministic.*/
