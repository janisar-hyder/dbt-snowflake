WITH source AS (
    SELECT * FROM {{ source('source', 'orders') }}
)

SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date,
    DATEDIFF(day, order_purchase_timestamp, order_delivered_customer_date) AS delivery_days,
    CASE 
        WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 'Delayed'
        ELSE 'On Time'
    END AS delivery_status
FROM source