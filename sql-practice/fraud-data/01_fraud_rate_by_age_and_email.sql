/*
Pattern: conditional aggregation (CASE WHEN inside an aggregate), HAVING
Level: medium

The fraud team wants to know whether "free email" is a stronger warning sign for some age groups than others.

For each customer_age group, return:
  - customer_age
  - applications      (total count)
  - frauds            (number of fraud applications)
  - fraud_rate_pct    (fraud rate as a percentage, 2 decimals)
  - free_email_rate_pct  (fraud rate % among applications with a free email)
  - paid_email_rate_pct  (fraud rate % among applications with a paid email)

Only include age groups with at least 1,000 applications.
Order by fraud_rate_pct, highest first.

Do it in ONE query with ONE GROUP BY (no joins, no subqueries).

Follow-up to think about: in which age group is free email the biggest multiplier (free rate / paid rate)?
*/

-- my answer


-- my explanation
/*

*/
