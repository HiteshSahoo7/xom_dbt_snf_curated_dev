with products as (
    select * from {{ ref('stg_talon_one__receipt_scan_sku') }}
),
deduped as (
    select distinct
    sku_id,
    product_name,
    predicted_category as product_category
    from products

)
select 
    {{dbt_utils.default__generate_surrogate_key(['sku_id'])}} as sk_product,
    *
from deduped