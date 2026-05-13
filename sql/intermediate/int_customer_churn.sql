CREATE TABLE intermediate.int_customer_churn AS

WITH base as(

	SELECT *
	FROM intermediate.int_customer_lifecycle

),

lead_dates as (

	SELECT 
		*,
		LEAD(revenue_month)
		OVER(
			PARTITION BY customer_id
			ORDER BY revenue_month
		) AS next_revenue_month
	
	FROM base
),

classified AS (

	SELECT 
		*,

		CASE 

			WHEN next_revenue_month IS NULL
				THEN 1

			WHEN next_revenue_month -revenue_month
				> INTERVAL '1 month'
				THEN 1

			ELSE 0

		END AS is_churned

	FROM lead_dates

			
)

SELECT * 
FROM classified;


select * from intermediate.int_customer_churn
order by customer_id, revenue_month
limit 50;