CREATE TABLE marts.mart_cohort_retention AS

WITH customer_cohorts AS (

	SELECT

		customer_id,
		
		MIN(revenue_month)
			AS cohort_month

	FROM intermediate.int_customer_monthly_revenue

	GROUP BY customer_id
			

),

customer_activity AS(

	SELECT 
		cmr.customer_id,
		c.cohort_month,
		cmr.revenue_month,
		DATE_PART(
			'month',
			AGE(cmr.revenue_month, c.cohort_month)
			) AS months_since_signup

		FROM intermediate.int_customer_monthly_revenue cmr

		JOIN customer_cohorts c
			ON cmr.customer_id = c.customer_id

),

retention AS (

	SELECT 
		cohort_month,

		months_since_signup,

		COUNT(DISTINCT customer_id)
			AS retained_customers

	FROM customer_activity

	GROUP BY 
		cohort_month,
		months_since_signup

)

SELECT *
FROM retention

ORDER BY 
	cohort_month,
	months_since_signup;

SELECT * FROM marts.mart_cohort_retention
LIMIT 20;