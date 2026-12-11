-- PesaPap Growth Analytics: SQL questions (provisional)
-- IMPORTANT: These eight questions are drafted from the available assignment
-- requirements because the original a-h task list has not yet been located.
-- Replace them if the official brief provides different wording/questions.

-- Data validation: check row counts and key uniqueness.
SELECT
    (SELECT COUNT(*) FROM users) AS user_rows,
    (SELECT COUNT(DISTINCT user_id) FROM users) AS unique_users,
    (SELECT COUNT(*) FROM transactions) AS transaction_rows,
    (SELECT COUNT(DISTINCT txn_id) FROM transactions) AS unique_transactions,
    (SELECT COUNT(*) FROM experiment) AS experiment_rows,
    (SELECT COUNT(DISTINCT user_id) FROM experiment) AS experiment_users;

-- (a) How many users signed up in each county and acquisition channel?
SELECT county, acquisition_channel, COUNT(*) AS users
FROM users
GROUP BY county, acquisition_channel
ORDER BY users DESC;

-- (b) What are monthly transaction volume, total value and average transaction value?
SELECT strftime('%Y-%m', txn_date) AS transaction_month,
       COUNT(*) AS transaction_count,
       ROUND(SUM(amount), 2) AS total_transaction_value,
       ROUND(AVG(amount), 2) AS average_transaction_value
FROM transactions
GROUP BY strftime('%Y-%m', txn_date)
ORDER BY transaction_month;

-- (c) Which products contribute the most transaction volume and value?
SELECT product, COUNT(*) AS transaction_count,
       ROUND(SUM(amount), 2) AS total_value,
       ROUND(AVG(amount), 2) AS average_value
FROM transactions
GROUP BY product
ORDER BY total_value DESC;

-- (d) Which acquisition channels bring users with the highest transaction activity?
SELECT u.acquisition_channel,
       COUNT(DISTINCT u.user_id) AS users,
       COUNT(t.txn_id) AS transactions,
       ROUND(SUM(t.amount), 2) AS transaction_value,
       ROUND(1.0 * COUNT(t.txn_id) / COUNT(DISTINCT u.user_id), 2) AS transactions_per_user
FROM users u
LEFT JOIN transactions t ON u.user_id = t.user_id
GROUP BY u.acquisition_channel
ORDER BY transactions_per_user DESC;

-- (e) What share of users made at least one transaction?
SELECT COUNT(*) AS total_users,
       COUNT(DISTINCT t.user_id) AS transacting_users,
       ROUND(100.0 * COUNT(DISTINCT t.user_id) / COUNT(*), 2) AS transacting_user_percent
FROM users u
LEFT JOIN transactions t ON u.user_id = t.user_id;

-- (f) What is the distribution of users by number of transactions?
WITH user_activity AS (
    SELECT u.user_id, COUNT(t.txn_id) AS transaction_count
    FROM users u
    LEFT JOIN transactions t ON u.user_id = t.user_id
    GROUP BY u.user_id
)
SELECT CASE
         WHEN transaction_count = 0 THEN 'No transactions'
         WHEN transaction_count = 1 THEN '1 transaction'
         WHEN transaction_count BETWEEN 2 AND 5 THEN '2-5 transactions'
         ELSE '6+ transactions'
       END AS activity_segment,
       COUNT(*) AS users
FROM user_activity
GROUP BY activity_segment
ORDER BY users DESC;

-- (g) RFM segmentation: classify users by recency, frequency and monetary value.
-- LAG is used to compare each user's latest transaction date with their previous one.
WITH ordered_txns AS (
    SELECT user_id, txn_date, amount,
           LAG(txn_date) OVER (PARTITION BY user_id ORDER BY txn_date) AS previous_txn_date
    FROM transactions
),
rfm AS (
    SELECT user_id,
           CAST(julianday('2026-06-15') - julianday(MAX(txn_date)) AS INTEGER) AS recency_days,
           COUNT(*) AS frequency,
           ROUND(SUM(amount), 2) AS monetary_value,
           MAX(previous_txn_date) AS previous_txn_date
    FROM ordered_txns
    GROUP BY user_id
)
SELECT user_id, recency_days, frequency, monetary_value, previous_txn_date,
       CASE
         WHEN recency_days <= 30 AND frequency >= 5 THEN 'High-value active'
         WHEN recency_days <= 60 AND frequency >= 3 THEN 'Active'
         WHEN frequency = 1 THEN 'One-time'
         ELSE 'Needs re-engagement'
       END AS rfm_segment
FROM rfm
ORDER BY monetary_value DESC;

-- (h) Cohort retention: monthly signup cohorts and subsequent monthly activity.
-- LAG identifies the previous observed activity month for each user.
WITH user_cohorts AS (
    SELECT user_id, strftime('%Y-%m', signup_date) AS cohort_month
    FROM users
),
monthly_activity AS (
    SELECT user_id, strftime('%Y-%m', txn_date) AS activity_month,
           COUNT(*) AS transactions
    FROM transactions
    GROUP BY user_id, strftime('%Y-%m', txn_date)
),
cohort_activity AS (
    SELECT c.cohort_month, a.activity_month, a.user_id,
           CAST((CAST(substr(a.activity_month, 1, 4) AS INTEGER) -
                 CAST(substr(c.cohort_month, 1, 4) AS INTEGER)) * 12 +
                (CAST(substr(a.activity_month, 6, 2) AS INTEGER) -
                 CAST(substr(c.cohort_month, 6, 2) AS INTEGER)) AS INTEGER) AS cohort_age_month,
           LAG(a.activity_month) OVER (PARTITION BY a.user_id ORDER BY a.activity_month) AS previous_activity_month
    FROM user_cohorts c
    JOIN monthly_activity a ON c.user_id = a.user_id
    WHERE a.activity_month >= c.cohort_month
)
SELECT cohort_month, cohort_age_month,
       COUNT(DISTINCT user_id) AS active_users,
       ROUND(100.0 * COUNT(DISTINCT user_id) /
             (SELECT COUNT(*) FROM user_cohorts uc WHERE uc.cohort_month = cohort_activity.cohort_month), 2)
             AS retention_percent,
       COUNT(DISTINCT previous_activity_month) AS users_with_previous_observed_month
FROM cohort_activity
GROUP BY cohort_month, cohort_age_month
ORDER BY cohort_month, cohort_age_month;
