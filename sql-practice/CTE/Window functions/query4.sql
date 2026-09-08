/*
For each row in the sales table, retrieve the previous sale's amount for the same region, ordered by sale_date. 
Return sale_id, region, sale_date, amount, and a column called prev_amount containing the amount from the immediately preceding sale in that region (or NULL if there is none).
Order results by region, then sale_date.
*/

SELECT
   sale_id,
   region,
   sale_date,
   amount,
   LAG(amount) OVER(PARTITION BY region ORDER BY sale_date) AS prev_amount
FROM sales 
ORDER BY 
   region, sale_date;


/*
Clean use of the window function pattern — LAG(amount) OVER (PARTITION BY region ORDER BY sale_date) is exactly right. 
The PARTITION BY region correctly scopes each region independently, and omitting a default argument lets NULL appear naturally for the first row in each partition, which is what the problem asks for. 
Final ORDER BY region, sale_date matches the required output order.
*/

