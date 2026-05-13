create table intermediate.int_customer_monthly_revenue AS

WITH monthly_sales AS (

	SELECT 

		customer_id,

		customer_name,
		
		DATE_TRUNC('month', order_date)
			AS revenue_month,

		SUM(sales) AS monthly_revenue,

		SUM(profit) AS monthly_profit,

		COUNT(DISTINCT order_id) 
			as total_orders

	FROM staging.stg_saas_sales

	GROUP BY
		customer_id,
		customer_name,
		revenue_month
		
)

SELECT * FROM monthly_sales;

select * from intermediate.int_customer_monthly_revenue;

