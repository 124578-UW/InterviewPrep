/*
Pattern: NTILE, conditional SUM, ratio of aggregates
Level: medium

Fraud teams often review only the riskiest 10% of applications. The question is:
"If each month we reviewed the 10% of applications with the HIGHEST credit_risk_score,
what share of that month's fraud would we catch?" This is called the top-decile capture rate.

For each month return:
  - month
  - frauds_in_top_10pct   (fraud applications in that month's riskiest 10%)
  - total_frauds          (all fraud applications that month)
  - capture_rate_pct      (frauds_in_top_10pct / total_frauds * 100, 1 decimal)

The 10% must be computed separately within each month, not across the whole year.
Order by month.

Follow-ups:
  - Reviewing 10% of applications at random would catch about 10% of fraud. How much better is credit_risk_score?
  - Many applications share the same credit_risk_score. How does NTILE handle ties, and could that bias the result?
*/

-- my answer


-- my explanation
/*

*/
