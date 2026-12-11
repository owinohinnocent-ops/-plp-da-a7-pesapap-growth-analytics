# PesaPap Fintech Growth Analytics

**Project:** Fintech Growth Analytics with SQL, KPIs and an Experiment  
**Company:** PesaPap (simulated Kenyan digital-payments start-up)

## Project purpose
This project analyses simulated user, transaction and onboarding-experiment data to describe growth, transaction behaviour, customer value and the performance of a simplified onboarding screen.

## Dataset files
The data are reproducible using `generate_data.py` (NumPy random seed 77).

| File/table | Description | Primary key | Foreign key |
|---|---|---|---|
| `users.csv` / `users` | 3,000 registered users, signup date, county and acquisition channel | `user_id` | — |
| `transactions.csv` / `transactions` | 12,000 transactions, date, product and amount | `txn_id` | `user_id` → `users.user_id` |
| `experiment.csv` / `experiment` | A/B assignment and binary conversion outcome for users | `user_id` | `user_id` → `users.user_id` |

## How to run
1. Install Python 3.10+.
2. Install dependencies: `pip install -r requirements.txt`.
3. Run `python generate_data.py` from the project root. This creates the three CSV files.
4. Open `pesapap_analysis.ipynb` in Jupyter or Google Colab.
5. Restart the kernel and run all cells from top to bottom.
6. Review the SQL in `sql/queries.sql` and the one-page memo in `reports/growth_memo.md`.

The notebook also generates the CSVs automatically if they are missing and creates `pesapap.db` locally.

## Headline recommendation
The experiment compares conversion in group B (simplified onboarding) with group A (existing onboarding). Use the notebook's observed conversion rates, 95% confidence interval and chi-square test before making a rollout decision. A higher observed rate alone is not sufficient evidence of a reliable improvement.

## Important note about SQL tasks
The exact official Assignment 5 SQL questions (a–h) were not available when this project was prepared. The eight questions in `sql/queries.sql` are **provisional business questions** drafted to cover the stated analytics requirements. Replace or amend them if the official brief specifies different questions.

## Reproducibility and limitations
- All records are simulated; results do not describe real PesaPap customers.
- The experiment is simulated with target conversion probabilities of 11% for A and 14% for B. Random sampling means observed rates will differ.
- Transaction amounts are simulated and should be interpreted as Kenyan shillings only if the assignment explicitly defines the currency as KES.
- The dataset has a finite observation window; recent signup cohorts have less follow-up time.
