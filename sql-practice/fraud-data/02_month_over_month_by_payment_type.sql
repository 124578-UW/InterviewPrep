/*
Pattern: CTEs, LAG, RANK, filtering on a window result, NULL handling
Level: medium

The monitoring team wants an alert list: payment types whose fraud rate went UP compared with the previous month.

Step by step:
  1. For each payment_type and month, compute the number of applications and the fraud rate (%).
  2. Ignore any payment_type + month with fewer than 1,000 applications (too small to trust).
  3. For each payment_type, compute the change in fraud rate vs that payment type's previous month,
     in percentage points (this month's rate minus last month's rate).
  4. Within each month, rank payment types by fraud rate, highest = 1.

Return payment_type, month, applications, fraud_rate_pct, change_pct_points, rank_in_month
ONLY for rows where the fraud rate increased. Round rates to 2 decimals.
Order by change_pct_points, biggest increase first.

Think about:
  - What does LAG return for month 0, and does your WHERE clause handle it correctly?
  - Why can't you put the window function directly in WHERE?
  - Does step 2 have to happen before or after step 3? Does it change the answer?
*/

-- my answer


-- my explanation
/*

*/
