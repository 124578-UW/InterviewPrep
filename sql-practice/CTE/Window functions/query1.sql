/*

For each department, assign a row number to every employee ordered by salary descending (highest salary = 1).
Return dept_id, emp_id, salary, and row_num (the assigned row number), ordered by dept_id ascending, then row_num ascending.
*/


SELECT 
   dept_id, 
   emp_id, salary, 
   ROW_NUMBER() OVER(PARTITION BY dept_id ORDER BY salary DESC) AS row_num
FROM 
   employees;
ORDER BY 
   dept_id ASC, row_num ASC;