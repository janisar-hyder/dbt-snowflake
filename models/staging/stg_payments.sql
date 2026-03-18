WITH source AS (
    SELECT * FROM {{ source('source', 'payments') }}
)

SELECT
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value,
    CURRENT_TIMESTAMP() AS dbt_loaded_at
FROM source