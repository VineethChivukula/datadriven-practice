WITH cte AS (
  SELECT
    SUBSTR(signup_date, 1, 7) AS signup_date,
    COUNT(*) AS signup_count
  FROM users
  WHERE account_status IS NOT NULL
  GROUP BY DATE_TRUNC('month', signup_date)
)
SELECT
  signup_date AS month,
  signup_count,
  signup_count::FLOAT AS signup_count_float
FROM
  cte
ORDER BY month
