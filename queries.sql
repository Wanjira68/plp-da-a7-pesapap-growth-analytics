
-- VALIDATION: Transactions before signup
SELECT
    COUNT(*) AS invalid_transactions,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM transactions), 2
    ) AS percentage_affected
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE t.txn_date < u.signup_date;


-- QUESTION A: Users registered in each county
SELECT county, COUNT(user_id) AS total_users
FROM users
GROUP BY county
ORDER BY total_users DESC;


-- QUESTION B: Users by acquisition channel
SELECT acquisition_channel, COUNT(user_id) AS total_users
FROM users
GROUP BY acquisition_channel
ORDER BY total_users DESC;


-- QUESTION C: Transaction value by product
SELECT
    t.product,
    COUNT(t.txn_id) AS total_transactions,
    SUM(t.amount) AS total_revenue
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE t.txn_date >= u.signup_date
GROUP BY t.product
ORDER BY total_revenue DESC;


-- QUESTION D: Monthly transaction value
SELECT
    strftime('%Y-%m', t.txn_date) AS transaction_month,
    COUNT(t.txn_id) AS total_transactions,
    SUM(t.amount) AS total_transaction_value
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE t.txn_date >= u.signup_date
GROUP BY transaction_month
ORDER BY transaction_month;


-- QUESTION E: Average transaction value by county
SELECT
    u.county,
    COUNT(t.txn_id) AS total_transactions,
    ROUND(AVG(t.amount), 2) AS average_transaction_value
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE t.txn_date >= u.signup_date
GROUP BY u.county
ORDER BY average_transaction_value DESC;


-- QUESTION F: Active transacting users by county
SELECT
    u.county,
    COUNT(DISTINCT t.user_id) AS active_users
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE t.txn_date >= u.signup_date
GROUP BY u.county
ORDER BY active_users DESC;


-- QUESTION G: Monthly revenue trend using CTE and LAG
WITH monthly_revenue AS (
    SELECT
        strftime('%Y-%m', t.txn_date) AS transaction_month,
        SUM(t.amount) AS revenue
    FROM transactions t
    JOIN users u ON t.user_id = u.user_id
    WHERE t.txn_date >= u.signup_date
    GROUP BY transaction_month
),
revenue_comparison AS (
    SELECT
        transaction_month,
        revenue,
        LAG(revenue) OVER (ORDER BY transaction_month)
            AS previous_month_revenue
    FROM monthly_revenue
)
SELECT
    transaction_month,
    revenue,
    previous_month_revenue,
    CASE
        WHEN previous_month_revenue IS NULL THEN 'First month'
        WHEN revenue > previous_month_revenue THEN 'Growth'
        WHEN revenue < previous_month_revenue THEN 'Decline'
        ELSE 'No change'
    END AS revenue_trend
FROM revenue_comparison
ORDER BY transaction_month;


-- QUESTION H: Classify users by transaction activity
WITH user_activity AS (
    SELECT
        u.user_id,
        u.county,
        COUNT(t.txn_id) AS total_transactions
    FROM users u
    LEFT JOIN transactions t
        ON u.user_id = t.user_id
        AND t.txn_date >= u.signup_date
    GROUP BY u.user_id, u.county
),
classified_users AS (
    SELECT
        user_id,
        county,
        total_transactions,
        CASE
            WHEN total_transactions >= 5 THEN 'High activity'
            WHEN total_transactions >= 2 THEN 'Medium activity'
            WHEN total_transactions = 1 THEN 'Low activity'
            ELSE 'No activity'
        END AS activity_level
    FROM user_activity
)
SELECT
    activity_level,
    COUNT(user_id) AS total_users
FROM classified_users
GROUP BY activity_level
ORDER BY total_users DESC;
