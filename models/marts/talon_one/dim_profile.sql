with profile as (

    select *
    from {{ ref('stg_talon_one__profile') }}

)

select

    {{ dbt_utils.generate_surrogate_key([
        'profile_id',
        'dbt_valid_from'
    ]) }} as sk_profile,

    profile_id,
    profile_integration_id,

    first_name,
    middle_name,
    last_name,

    birth_date,

    email_id,
    phone_number,

    city,
    province,
    postal_code,
    country,

    signup_campaign,
    signup_channel,

    loyalty_joined_at,

    current_tier,
    current_tier_started_at,
    current_tier_expires_at,

    highest_reward,

    dbt_valid_from as effective_from_date,

    coalesce(
        dbt_valid_to,
        '9999-12-31'::timestamp_ntz
    ) as effective_to_date,

    case
        when dbt_valid_to is null then true
        else false
    end as is_current

from profile