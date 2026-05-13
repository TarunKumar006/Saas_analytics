CREATE TABLE marts.mart_mrr AS

SELECT

    revenue_month,

    SUM(monthly_revenue) AS MRR,

    COUNT(DISTINCT customer_id)
        AS active_customers,

    SUM(monthly_profit)
        AS total_profit

FROM intermediate.int_customer_monthly_revenue

GROUP BY revenue_month

ORDER BY revenue_month;

SELECT *
FROM marts.mart_mrr
ORDER BY revenue_month;