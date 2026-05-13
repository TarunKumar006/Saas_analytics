CREATE TABLE marts.mart_clv AS

WITH customer_totals AS (

    SELECT

        customer_id,

        customer_name,

        SUM(monthly_revenue)
            AS lifetime_revenue,

        SUM(monthly_profit)
            AS lifetime_profit,

        COUNT(DISTINCT revenue_month)
            AS active_months,

        AVG(monthly_revenue)
            AS avg_monthly_revenue

    FROM intermediate.int_customer_monthly_revenue

    GROUP BY
        customer_id,
        customer_name

)

SELECT

    *,

    ROUND(
        lifetime_revenue / NULLIF(active_months, 0),
        2
    ) AS revenue_per_month

FROM customer_totals;

SELECT *
FROM marts.mart_clv
ORDER BY lifetime_revenue DESC
LIMIT 20;