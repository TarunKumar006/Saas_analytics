create table intermediate.int_customer_lifecycle as

with base as (

	select * 
	from intermediate.int_customer_monthly_revenue

),

lagged as (

	SELECT *,

	LAG(revenue_month)
	over(

		partition by customer_id
		order by revenue_month

	) as prev_revenue_month
	
	FROM base 
),

classified as (
	select 
	     *,
		 CASE
		 	WHEN prev_revenue_month IS NULL
			 	THEN 'new'
			
			WHEN revenue_month - prev_revenue_month
				> INTERVAL '1 month'
				THEN 'reactived'

			ELSE 'active'

		END AS customer_status

	FROM lagged

			
)

SELECT * from classified;

SELECT * 
FROM intermediate.int_customer_lifecycle
ORDER BY customer_id, revenue_month
limit 50;
;

drop table intermediate.int_customer_lifecycle;