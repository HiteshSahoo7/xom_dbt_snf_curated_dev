-- fact_receipt_item.sql

with receipt_header as (

    select *
    from {{ ref('stg_talon_one__receipt_scan_header') }}

),

receipt_sku as (

    select *
    from {{ ref('stg_talon_one__receipt_scan_sku') }}

),

dim_profile as (

    select *
    from {{ ref('dim_profile') }}

),

dim_product as (

    select *
    from {{ ref('dim_product') }}

),

dim_vendor as (

    select *
    from {{ ref('dim_vendor') }}

),

fact_base as (

    select

        h.header_id,
        h.profile_id,
        h.vendor,
        h.transaction_timestamp,

        s.sku_id,
        s.quantity,
        s.unit_price,

        s.quantity * s.unit_price as total_amount

    from receipt_header h

    inner join receipt_sku s
        on h.header_id = s.header_id

)

select

    -- Fact Surrogate Key
    {{ dbt_utils.generate_surrogate_key([
        'f.header_id',
        'f.sku_id'
    ]) }} as sk_receipt_item,

    -- Foreign Keys
    p.sk_profile,
    pr.sk_product,
    v.sk_vendor,

    to_number(
        to_char(
            cast(f.transaction_timestamp as date),
            'YYYYMMDD'
        )
    ) as date_key,

    -- Degenerate Dimension
    f.header_id,

    -- Business Keys (optional but useful)
    f.profile_id,
    f.sku_id,

    -- Measures
    f.quantity,
    f.unit_price,
    f.total_amount,

    -- Audit
    f.transaction_timestamp

from fact_base f

left join dim_product pr
    on f.sku_id = pr.sku_id

left join dim_vendor v
    on f.vendor = v.vendor_name

left join dim_profile p
    on f.profile_id = p.profile_id

    and f.transaction_timestamp >= p.effective_from_date

    and f.transaction_timestamp <
        coalesce(
            p.effective_to_date,
            '9999-12-31'
        )