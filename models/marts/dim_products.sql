WITH products AS (
    SELECT * FROM {{ ref('stg_products') }}
)
SELECT
    product_id,
    product_category_name,
    product_weight_g,
    product_length_cm * product_height_cm * product_width_cm AS product_volume_cm3,
    CURRENT_TIMESTAMP() AS dbt_loaded_at
FROM products