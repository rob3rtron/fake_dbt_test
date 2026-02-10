-- File: models/report_customer_monthly_revenue.sql

SELECT
    customer_id,
    EXTRACT(MONTH FROM DATE(o.order_date)) AS sales_month,
    SUM(CAST(line_item_revenue AS FLOAT64)) AS total_monthly_revenue
FROM
    -- Notice we are SELECTing from the "stg_order_items" model,
    -- NOT from a raw table. dbt handles the dependency.
    {{ ref('stg_order_items') }}
GROUP BY
    1, 2  -- Group by customer_id and sales_month
ORDER BY
    1, 2


