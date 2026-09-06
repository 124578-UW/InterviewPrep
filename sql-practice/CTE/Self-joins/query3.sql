/*
Write a query that references the employees table twice in the FROM clause using two different aliases — e1 and e2 — and returns every combination of e1.name and e2.name where both employees belong to the same dept_id. 
Return columns named employee_1 and employee_2, ordered by employee_1, then employee_2.
*/


SELECT 
   e1.name AS employee_1, 
   e2.name AS employee_2 
FROM 
   employees e1 
JOIN 
   employees e2 
ON 
   e1.dept_id = e2.dept_id 
ORDER BY 
   employee_1, employee_2;


/*
same table, two aliases, joined on e1.dept_id = e2.dept_id, output columns properly aliased and ordered. 
The query produces the full cross-product within each department, which is exactly what this drill asks for. 
One thing worth noticing: the result includes self-pairs like ["Ava Chen","Ava Chen"] and mirror pairs like ["Ben Ortiz","Ava Chen"] / ["Ava Chen","Ben Ortiz"] — when you graduate to real self-join problems, you'll often add a condition like e1.emp_id <> e2.emp_id or e1.emp_id < e2.emp_id to eliminate those, but that's the next layer, not this drill.
*/
