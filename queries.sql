-- PesaPap Growth Analytics: SQL business questions
-- NOTE: These are provisional business questions based on the available project brief.
-- Replace them if your lecturer supplied a separate official list of questions (a)-(h).

-- Validation: check that the three source tables contain records.
SELECT 'users' AS table_name, COUNT(*) AS row_count FROM users
UNION ALL
SELECT 'transactions', COUNT(*) FROM transactions
UNION ALL
SELECT 'experiment', COUNT(*) FROM experiment;

-- (a) How many users signed up in each county?
SELECT county, COUNT(*) AS user_signups
FROM users
GROUP BY county
ORDER BY user_signups DESC;

-- (b) Which acquisition channels brought in the most users?
SELECT acquisition_channel, COUNT(*) AS user_signups
FROM users
GROUP BY acquisition_channel
ORDER BY user_signups DESC;

-- (c) What is the number and total value of transactions by product?
SELECT product,
       COUNT(*) AS transaction_count,
       ROUND(SUM(amount), 2) AS total_transaction_value
FROM transactions
GROUP BY product
ORDER BY total_transaction_value DESC;

-- (d) What are the monthly transaction volumes and total transaction values?
SELECT strftime('%Y-%m', txn_date) AS transaction_month,
       COUNT(*) AS transaction_count,
       ROUND(SUM(amount), 2) AS total_transaction_value
FROM transactions
GROUP BY strftime('%Y-%m', txn_date)
ORDER BY transaction_month;

-- (e) How many distinct users made transactions, by product?
SELECT product,
       COUNT(DISTINCT user_id) AS transacting_users
FROM transactions
GROUP BY product
ORDER BY transacting_users DESC;

-- (f) What is the average transaction value for each product?
SELECT product,
       ROUND(AVG(amount), 2) AS average_transaction_value
FROM transactions
GROUP BY product
ORDER BY average_transaction_value DESC;

-- (g) How did monthly transaction value change from the previous month?
-- Uses a CTE, CASE WHEN, and LAG as required.
WITH monthly_value AS (
    SELECT strftime('%Y-%m', txn_date) AS transaction_month,
           SUM(amount) AS total_value
    FROM transactions
    GROUP BY strftime('%Y-%m', txn_date)
),
month_comparison AS (
    SELECT transaction_month,
           total_value,
           LAG(total_value) OVER (ORDER BY transaction_month) AS previous_month_value
    FROM monthly_value
)
SELECT transaction_month,
       ROUND(total_value, 2) AS total_value,
       ROUND(previous_month_value, 2) AS previous_month_value,
       CASE
           WHEN previous_month_value IS NULL THEN 'No previous month'
           WHEN total_value > previous_month_value THEN 'Increased'
           WHEN total_value < previous_month_value THEN 'Decreased'
           ELSE 'No change'
       END AS month_on_month_direction
FROM month_comparison
ORDER BY transaction_month;

-- (h) How did the number of transacting users change month to month?
-- Uses a CTE, CASE WHEN, and LAG as required.
WITH monthly_users AS (
    SELECT strftime('%Y-%m', txn_date) AS transaction_month,
           COUNT(DISTINCT user_id) AS active_transacting_users
    FROM transactions
    GROUP BY strftime('%Y-%m', txn_date)
),
user_comparison AS (
    SELECT transaction_month,
           active_transacting_users,
           LAG(active_transacting_users) OVER (ORDER BY transaction_month) AS previous_month_users
    FROM monthly_users
)
SELECT transaction_month,
       active_transacting_users,
       previous_month_users,
       CASE
           WHEN previous_month_users IS NULL THEN 'No previous month'
           WHEN active_transacting_users > previous_month_users THEN 'Increased'
           WHEN active_transacting_users < previous_month_users THEN 'Decreased'
           ELSE 'No change'
       END AS user_trend
FROM user_comparison
ORDER BY transaction_month;
