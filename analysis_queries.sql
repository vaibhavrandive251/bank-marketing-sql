-- 1. Data Verification
SELECT COUNT(*) AS total_rows FROM bank_data;
SELECT * FROM bank_data LIMIT 10;
SELECT deposit, COUNT(*) AS count FROM bank_data GROUP BY deposit;

-- 2. Basic Analysis
-- Subscription rate by job
SELECT job,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN deposit='yes' THEN 1 ELSE 0 END) AS subscribed,
       ROUND(SUM(CASE WHEN deposit='yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS subscription_rate
FROM bank_data
GROUP BY job
ORDER BY subscription_rate DESC;

-- Subscription rate by education
SELECT education,
       COUNT(*) AS total,
       SUM(CASE WHEN deposit='yes' THEN 1 ELSE 0 END) AS subscribed,
       ROUND(SUM(CASE WHEN deposit='yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS subscription_rate
FROM bank_data
GROUP BY education
ORDER BY subscription_rate DESC;

-- Average balance by deposit
SELECT deposit, ROUND(AVG(balance),2) AS avg_balance
FROM bank_data
GROUP BY deposit;

-- Average call duration by deposit
SELECT deposit, ROUND(AVG(duration),2) AS avg_call_duration
FROM bank_data
GROUP BY deposit;

-- 3. Advanced Analysis
-- Top 5 months with highest subscriptions
SELECT month, COUNT(*) AS subscriptions
FROM bank_data
WHERE deposit='yes'
GROUP BY month
ORDER BY subscriptions DESC
LIMIT 5;

-- Housing loan effect on subscription
SELECT housing,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN deposit='yes' THEN 1 ELSE 0 END) AS subscribed,
       ROUND(SUM(CASE WHEN deposit='yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS subscription_rate
FROM bank_data
GROUP BY housing;