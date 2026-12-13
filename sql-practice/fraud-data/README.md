# SQL on real fraud data

These problems run on the real Bank Account Fraud dataset (1M applications) from my fraud project, not toy tables.

## Setup (once per session)
```bash
duckdb
```
Then inside DuckDB:
```sql
.read setup.sql
```
That creates a table-like view called `applications`. Check it with `DESCRIBE applications;`.

## Columns you'll need
| Column | Meaning |
|---|---|
| `fraud_bool` | 1 = fraud, 0 = genuine |
| `month` | 0 to 7 |
| `customer_age` | Age bucket: 10, 20, ..., 90 |
| `email_is_free` | 1 = free email (Gmail-style), 0 = paid/work |
| `payment_type` | Anonymized codes AA to AE |
| `credit_risk_score` | Higher = riskier |

## Problems (medium)
1. `01_fraud_rate_by_age_and_email.sql`: conditional aggregation, `HAVING`
2. `02_month_over_month_by_payment_type.sql`: `LAG`, `RANK`, CTEs, NULL handling
3. `03_top_decile_capture.sql`: `NTILE`, capture rate (a real fraud-team metric)
