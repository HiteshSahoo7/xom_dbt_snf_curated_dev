with achievement as (

    select *
    from {{ ref('stg_talon_one__achievement') }}

),

dim_profile as (

    select *
    from {{ ref('dim_profile') }}

)

select

    {{ dbt_utils.generate_surrogate_key([
        'a.profile_id',
        'a.achievement_id'
    ]) }} as sk_achievement_fact,

    -- FK
    p.sk_profile,

    -- Date FK
    to_number(
        to_char(
            cast(a.ends_at as date),
            'YYYYMMDD'
        )
    ) as date_key,

    -- Degenerate Dimensions
    a.achievement_id,
    a.campaign_id,

    a.profile_id,

    a.started_at,
    a.ends_at

from achievement a

left join dim_profile p
    on a.profile_id = p.profile_id

    and a.ends_at >= p.effective_from_date

    and a.ends_at <
        coalesce(
            p.effective_to_date,
            '9999-12-31'
        )