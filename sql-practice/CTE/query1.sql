/* 
Component: Writing a basic CTE (WITH clause)
This drills the foundational syntax of defining a named result set using WITH ... AS (...), which is the first building block of a multi-step CTE chain — the full technique adds multiple chained CTEs and/or a correlated subquery that references an outer query's row.
Using a single CTE, find all employees who were hired before January 1, 2020. Return emp_id and name, ordered by hire_date ascending.
*/

--my answer 

WITH results AS(

SELECT emp_id, name, hire_date 
FROM employees 
WHERE hire_date < '2020-01-01' 
)

SELECT * FROM results
ORDER BY hire_date ASC; 

--my explannation

/* 
The CTE is results which filters the records based on the hire date from the table employees, and then returns the employee id, their name and the date thwy were hired! 
Asterisk returns all the results from teh CTE. 