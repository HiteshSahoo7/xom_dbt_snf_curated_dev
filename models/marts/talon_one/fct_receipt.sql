-- fact_receipt.sql

with receipt_header as (

    select *
    from {{ ref('stg_talon_one__receipt_scan_header') }}

),

dim_profile as (

    select *
    from {{ ref('dim_profile') }}

),

dim_vendor as (

    select *
    from {{ ref('dim_vendor') }}

)

select

    {{ dbt_utils.generate_surrogate_key([
        'header_id'
    ]) }} as sk_receipt,

    -- Foreign Keys
    p.sk_profile,
    v.sk_vendor,

    to_number(
        to_char(
            cast(h.transaction_timestamp as date),
            'YYYYMMDD'
        )
    ) as date_key,

    -- Degenerate Dimension
    h.header_id,

    h.profile_id,

    -- Receipt-level Measures
    h.total,
    h.points_earned_per_transaction,

    -- Useful Attributes
    h.program_id,
    h.campaign_id,
    h.status,

    h.transaction_timestamp

from receipt_header h

left join dim_vendor v
    on h.vendor = v.vendor_name

left join dim_profile p
    on h.profile_id = p.profile_id

    and h.transaction_timestamp >= p.effective_from_date

    and h.transaction_timestamp <
        coalesce(
            p.effective_to_date,
            '9999-12-31'
        )