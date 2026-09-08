/*
The sales team wants to understand how each employee's sales are trending over time. 
Using the sales table, write a query that returns each row's emp_id, sale_date, amount, and the amount from that same employee's immediately preceding sale (call it prev_amount). Order results by emp_id and sale_date.
*/

SELECT 
    emp_id,
    sale_date,
    amount,
    LAG(amount) OVER(PARTITION BY emp_id) AS prev_amount
FROM sales 
ORDER BY
    emp_id, sale_date;


/*
Clean use of LAG(amount) OVER (PARTITION BY emp_id) — partitioning by employee is exactly right to keep each person's sales history separate. One small note: you're missing ORDER BY sale_date inside the window clause itself (OVER (PARTITION BY emp_id ORDER BY sale_date)). Without it, the ordering of rows within the partition is undefined, so prev_amount could pull from any row, not necessarily the chronologically preceding one. The final ORDER BY only affects output display, not window frame evaluation. 
In this dataset the results happen to look correct, but it's a latent bug worth fixing.
*/

