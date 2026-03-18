WITH orders AS (
    SELECT * FROM {{ ref('stg_orders') }}
),
payments AS (
    SELECT 
        order_id,
        SUM(CASE WHEN payment_type = 'credit_card' THEN payment_value ELSE 0 END) AS credit_card_amount,
        SUM(payment_value) AS total_payment_amount
    FROM {{ ref('stg_payments') }}
    GROUP BY 1
)
SELECT 
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.delivery_days,
    o.delivery_status,
    COALESCE(p.total_payment_amount, 0) AS total_payment_amount,
    COALESCE(p.credit_card_amount, 0) AS credit_card_amount
FROM orders o
LEFT JOIN payments p ON o.order_id = p.order_id