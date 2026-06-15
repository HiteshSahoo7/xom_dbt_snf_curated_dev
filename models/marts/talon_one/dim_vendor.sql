with vendors as (

    select *
    from {{ ref('stg_talon_one__receipt_scan_header') }}

),

deduped as (

    select distinct

        vendor as vendor_name

    from vendors

    where vendor_name is not null

)

select

    {{ dbt_utils.generate_surrogate_key(['vendor_name']) }}
        as sk_vendor,

    vendor_name

from deduped