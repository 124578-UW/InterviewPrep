# SQL on a 1M-row fraud dataset

Problems written against the [Bank Account Fraud dataset](https://github.com/feedzai/bank-account-fraud) (Feedzai, NeurIPS 2022): 1,000,000 synthetic bank account applications over 8 months, about 1.1% fraudulent.

## Setup
1. Download `Base.csv` from the dataset's Kaggle page into `data/` in this folder.
2. Run `duckdb` from this folder, then `.read setup.sql`.

## Schema: `applications`
One row per account application.

| Column | Type | Values / meaning |
|---|---|---|
| `fraud_bool` | INT | **Target.** 1 = fraud, 0 = genuine |
| `month` | INT | 0 to 7, month the application was made |
| `customer_age` | INT | Age bucket: 10, 20, ..., 90 |
| `income` | DOUBLE | Annual income decile, 0.1 to 0.9 |
| `email_is_free` | INT | 1 = free email domain, 0 = paid |
| `name_email_similarity` | DOUBLE | 0 to 1, how similar the email is to the applicant's name |
| `payment_type` | VARCHAR | Anonymized: AA, AB, AC, AD, AE |
| `employment_status` | VARCHAR | Anonymized: CA to CG |
| `housing_status` | VARCHAR | Anonymized: BA to BG |
| `credit_risk_score` | INT | -170 to 389, higher = riskier |
| `proposed_credit_limit` | DOUBLE | 190 to 2,100 |
| `intended_balcon_amount` | DOUBLE | Initial transfer amount; negative = missing |
| `has_other_cards` | INT | 1 = already has cards with this bank |
| `bank_months_count` | INT | Age of previous account in months; -1 = missing |
| `prev_address_months_count` | INT | Months at previous address; -1 = missing |
| `current_address_months_count` | INT | Months at current address; -1 = missing |
| `days_since_request` | DOUBLE | Days between request and application |
| `zip_count_4w` | INT | Applications from the same zip code in the last 4 weeks |
| `velocity_6h` | DOUBLE | Avg applications per hour in the last 6 hours |
| `velocity_24h` | DOUBLE | Avg applications per hour in the last 24 hours |
| `velocity_4w` | DOUBLE | Avg applications per hour in the last 4 weeks |
| `bank_branch_count_8w` | INT | Applications at the same branch in the last 8 weeks |
| `date_of_birth_distinct_emails_4w` | INT | Distinct emails used with the same date of birth, last 4 weeks |
| `device_distinct_emails_8w` | INT | Distinct emails used from the same device, last 8 weeks; -1 = missing |
| `device_fraud_count` | INT | Past fraud on the same device (always 0 in this file) |
| `device_os` | VARCHAR | windows, macintosh, linux, x11, other |
| `source` | VARCHAR | INTERNET or TELEAPP |
| `session_length_in_minutes` | DOUBLE | -1 = missing |
| `keep_alive_session` | INT | 1 = user chose to stay logged in |
| `phone_home_valid` | INT | 1 = valid home phone |
| `phone_mobile_valid` | INT | 1 = valid mobile phone |
| `foreign_request` | INT | 1 = request from a different country than the bank |

## Problems
| # | Problem | Patterns |
|---|---|---|
| 1 | [Fraud rate by age and email type](01_fraud_rate_by_age_and_email.sql) | Conditional aggregation, `HAVING`, `NULLIF` |
| 2 | [Month-over-month change by payment type](02_month_over_month_by_payment_type.sql) | CTEs, `LAG`, `RANK` |
| 3 | [Top-decile capture rate](03_top_decile_capture.sql) | `NTILE`, ratio of aggregates |
