with activity as (

    select *
    from {{ ref('stg_talon_one__activity') }}

),

dim_profile as (

    select *
    from {{ ref('dim_profile') }}

)

select

    {{ dbt_utils.generate_surrogate_key([
        'activity_id'
    ]) }} as sk_activity_fact,

    -- FK
    coalesce(p.sk_profile, '-999') as sk_profile,

    -- Date FK
    to_number(
        to_char(
            cast(a.created_at as date),
            'YYYYMMDD'
        )
    ) as date_key,

    -- Degenerate Dimensions
    a.activity_id,
    a.transaction_uuid,
    a.program_id,
    a.campaign_id,
    a.subledger_id,

    -- Customer Business Keys
    p.profile_id,
    a.profile_integration_id,

    -- Descriptive
    a.activity_name,
    a.activity_type,

    -- Measure
    a.loyalty_points,

    -- Dates
    a.created_at,
    a.start_date,
    a.expiry_date

from activity a

--look up to fetch from SCD table
left join dim_profile p
    on a.profile_integration_id = p.profile_integration_id

    --and a.created_at >= p.effective_from_date

    -- and a.created_at <
    --     coalesce(
    --         p.effective_to_date,
    --         '9999-12-31'
    --    )