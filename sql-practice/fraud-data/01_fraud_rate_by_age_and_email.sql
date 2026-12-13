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

SELECT
    customer_age,

    COUNT(*) AS applications,

    SUM(CASE
        WHEN fraud_bool = 1 THEN 1
        ELSE 0
    END) AS frauds,

    ROUND(
        100.0 * SUM(CASE WHEN fraud_bool = 1 THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS fraud_rate_pct,

    ROUND(
        100.0 * SUM(CASE
            WHEN email_is_free = 1 AND fraud_bool = 1 THEN 1
            ELSE 0
        END)
        / NULLIF(SUM(CASE
            WHEN email_is_free = 1 THEN 1
            ELSE 0
        END), 0),
        2
    ) AS free_email_rate_pct,

    ROUND(
        100.0 * SUM(CASE
            WHEN email_is_free = 0 AND fraud_bool = 1 THEN 1
            ELSE 0
        END)
        / NULLIF(SUM(CASE
            WHEN email_is_free = 0 THEN 1
            ELSE 0
        END), 0),
        2
    ) AS paid_email_rate_pct

FROM applications

GROUP BY customer_age

HAVING COUNT(*) >= 1000

ORDER BY fraud_rate_pct DESC;

-- my explanation
/*
One pass over the table, grouped by age. Each rate is a conditional count of frauds divided by a
conditional count of applications in the same slice. NULLIF guards against dividing by zero if an
age group has no free or no paid emails. HAVING filters groups after aggregation, which WHERE cannot do.
*/
