-- Task 1: Active Monthly Recurring Revenue (MRR) by Plan
-- Calculate total MRR (total_mrr) and active subscriber count (active_subscribers) for each plan where status is 'ACTIVE'.
-- Order by total_mrr DESC.

SELECT 
    plan_name,
    COUNT(id) AS active_subscribers,
    SUM(monthly_amount) AS total_mrr
FROM subscriptions
WHERE status = 'ACTIVE'
GROUP BY plan_name
ORDER BY total_mrr DESC;
