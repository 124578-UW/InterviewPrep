/*Each employee row in the employees table has a manager_id column that references another employee's emp_id. Write a query that returns every employee whose salary is strictly greater than their direct manager's salary. For each such employee, return the employee's name, their salary, their manager's name, and their manager's salary. Order the results by the employee's salary descending.

Output columns: employee_name, employee_salary, manager_name, manager_salary
Order by: employee_salary DESC
*/

SELECT e1.name AS employee_name, e1.salary AS employee_salary, e2.name AS manager_name, e2.salary AS manager_salary
FROM 
   employees e1 
JOIN 
   employees e2
ON 
   e1.manager_id = e2.emp_id 
WHERE 
   e1.salary > e2.salary
ORDER BY 
  employee_salary DESC;


/*
The query is logically sound — the self-join pattern is right: aliasing employees twice, joining on e1.manager_id = e2.emp_id, filtering with e1.salary > e2.salary, and ordering by employee_salary DESC all match the spec perfectly.

The "no rows" result is almost certainly a data issue (empty table or no employees actually earning more than their manager), not a logic flaw. One edge case worth knowing: employees with a NULL manager_id (e.g. the CEO) are silently excluded by the INNER JOIN — that's correct behavior here, since you can't compare salaries without a manager row to join to. 
*/