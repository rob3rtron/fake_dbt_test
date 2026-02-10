-- File: models/stg_order_items.sql

SELECT
    od.order_id,
    o.customer_id,
    o.order_date,
    CAST(od.quantity AS INT64) * CAST(p.unit_price AS FLOAT64) AS line_item_revenue
FROM
    in_c_fake_company_data.order_details AS od
JOIN
    in_c_fake_company_data.orders AS o ON od.order_id = o.order_id
JOIN
    in_c_fake_company_data.products AS p ON od.product_id = p.product_id
WHERE

    o.status != 'canceled'
