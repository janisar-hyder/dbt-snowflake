WITH customers AS (
    SELECT * FROM {{ ref('stg_customers') }}
),
orders AS (
    SELECT 
        customer_id,
        MIN(order_purchase_timestamp) AS first_order_date,
        MAX(order_purchase_timestamp) AS last_order_date,
        COUNT(*) AS total_orders
    FROM {{ ref('stg_orders') }}
    GROUP BY 1
)
SELECT 
    c.customer_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    o.first_order_date,
    o.last_order_date,
    o.total_orders,
    CASE 
        WHEN o.total_orders = 1 THEN 'New'
        WHEN o.total_orders >= 5 THEN 'Loyal'
        ELSE 'Regular'
    END AS customer_segment
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id