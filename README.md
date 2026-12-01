
# PesaPap Growth Analytics

## Project Overview

This project analyses PesaPap, a Kenyan digital-payments start-up, to understand user growth, transaction performance, customer activity and onboarding conversion.

The analysis uses Python, Pandas, SQLite and SQL to produce a KPI scorecard, customer RFM segments, cohort retention analysis and an onboarding experiment evaluation.

## Dataset Tables

| Table | Description | Primary Key | Foreign Key |
|---|---|---|---|
| users | Registered users, signup dates, counties and acquisition channels | user_id | None |
| transactions | User transactions, dates, products and amounts | txn_id | user_id references users.user_id |
| experiment | Onboarding experiment group and conversion outcome | user_id | user_id references users.user_id |

## How to Run

1. Install the required libraries:

   `pip install -r requirements.txt`

2. Run the data generator:

   `python generate_data.py`

3. Open `pesapap_analysis.ipynb` in Jupyter or Google Colab.

4. Run all notebook cells from top to bottom. The notebook creates the SQLite database and performs the analysis.

5. Review the SQL queries in `sql/queries.sql` and the growth memo in `reports/growth_memo.md`.

## Key Findings

- PesaPap recorded 3,000 registered users.
- There were 8,263 valid transactions worth KES 10,956,778.
- The average transaction value was KES 1,326.
- Send Money generated the highest transaction value at KES 3,823,065.
- Group B achieved a 13.81% conversion rate compared with 10.46% for Group A, a relative lift of 31.96%.

## Headline Recommendation

PesaPap should consider a monitored phased rollout of the simplified onboarding screen because Group B achieved a statistically significant improvement in conversion. The company should continue monitoring activation, transaction activity and conversion performance.

## Data Quality Note

A total of 3,737 transactions (31.14%) occurred before the recorded signup date. These records were excluded from the analysis because transactions should not occur before registration.

## Project Files

- `generate_data.py` – generates the datasets.
- `pesapap_analysis.ipynb` – complete analysis notebook.
- `sql/queries.sql` – validation query and eight business questions.
- `reports/growth_memo.md` – growth recommendation memo.
- `requirements.txt` – required Python libraries.
- `.gitignore` – excludes generated data and database files.
