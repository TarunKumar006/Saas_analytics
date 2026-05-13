CREATE TABLE staging.stg_saas_sales AS

WITH source AS (

    SELECT *
    FROM raw.saas_sales

),

cleaned AS (

    SELECT

        "Row ID" AS row_id,

        "Order ID" AS order_id,

        TO_DATE("Order Date", 'MM/DD/YYYY')
            AS order_date,

        "Date Key" AS date_key,

        TRIM("Contact Name")
            AS contact_name,

        LOWER(TRIM("Country"))
            AS country,

        LOWER(TRIM("City"))
            AS city,

        UPPER(TRIM("Region"))
            AS region,

        LOWER(TRIM("Subregion"))
            AS subregion,

        TRIM("Customer")
            AS customer_name,

        "Customer ID"
            AS customer_id,

        LOWER(TRIM("Industry"))
            AS industry,

        LOWER(TRIM("Segment"))
            AS segment,

        LOWER(TRIM("Product"))
            AS product,

        TRIM("License")
            AS license,

        CAST("Sales" AS NUMERIC(12,2))
            AS sales,

        "Quantity" 
			as quantity,

        "Discount"
			as discount,

        CAST("Profit" AS NUMERIC(12,2))
            AS profit

    FROM source

)
SELECT *
FROM cleaned;

select * from staging.stg_saas_sales;


drop table staging.stg_saas_sales;