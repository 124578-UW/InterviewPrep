/*
Using a single CTE, find the average salary across all employees. Then query that CTE to return every employee whose salary is greater than that average.

Return the columns name and salary, ordered by salary descending.
*/

WITH avg_salary_results AS(
SELECT AVG(salary) AS avg_salary
FROM employees 
)

SELECT name, salary 
FROM employees
WHERE salary > (SELECT avg_salary FROM avg_salary_results)
ORDER BY salary DESC; 


-- my explanation 

/* The CTE returns a scalar value which is used in the subquery to filter the records based on the salary comparison.