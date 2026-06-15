with receipt_item as (

    select *
    from {{ ref('fct_receipt_item') }}

),

product as (

    select *
    from {{ ref('dim_product') }}

)

select

    ri.date_key,

    ri.sk_product,

    p.sku_id,

    p.product_name,

    p.product_category,

    count(distinct ri.header_id) as receipt_count,

    count(distinct ri.sk_profile) as customer_count,

    sum(ri.quantity) as quantity_sold,

    sum(ri.total_amount) as revenue,

    avg(ri.unit_price) as avg_unit_price,

    min(ri.unit_price) as min_unit_price,

    max(ri.unit_price) as max_unit_price

from receipt_item ri

inner join product p
    on ri.sk_product = p.sk_product

group by

    ri.date_key,

    ri.sk_product,

    p.sku_id,

    p.product_name,

    p.product_category