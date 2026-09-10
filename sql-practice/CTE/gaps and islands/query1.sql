/*For each employee, number their login records in chronological order, starting at 1 for their earliest login. 
Return emp_id, login_date, and a column called login_rank representing that sequential position. 
Order results by emp_id ascending, then login_date ascending.*/



SELECT 
   emp_id,
   login_date,
   ROW_NUMBER() OVER(PARTITION BY emp_id ORDER BY login_date ASC) AS login_rank
FROM logins
ORDER BY emp_id ASC, login_date ASC;

