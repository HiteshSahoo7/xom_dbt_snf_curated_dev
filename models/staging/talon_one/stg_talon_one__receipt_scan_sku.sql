with source as (
        select * from {{ source('talon_one', 'TB_RECEIPT_SCAN') }}
  ),
  renamed as (
      select
        s.header_id, 
        s.profile_id,
        s.profile_integration_id,
        c.value:sku::string as sku_id,
        c.value:predicted_category::string as predicted_category,
        c.value:product_name::string as product_name,
        c.value:quantity::number as quantity,
        c.value:unit_price::number(38,2) as unit_price

      from source s,
      LATERAL FLATTEN(INPUT => s.cart_items) c
  )
  select * from renamed
    