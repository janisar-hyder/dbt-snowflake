WITH source AS (
    SELECT * FROM {{ source('source', 'customers') }}
)

SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state,
    CURRENT_TIMESTAMP() AS dbt_loaded_at
FROM source