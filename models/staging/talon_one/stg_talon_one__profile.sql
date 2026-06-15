with source as (

    select * from {{ ref('tb_profile_snapshot') }}

)

select
    id as profile_id,
    lower(profile_integration_id) as profile_integration_id,
    first_name,
    middle_name,
    last_name,
    birth_date,
    lower(email) as email_id,
    phone_number,
    third_party_id,
    address_line_1,
    address_line_2,
    city,
    province,
    postal_code,
    country,
    signup_campaign,
    signup_channel,
    loyalty_joined_at,
    source_store,
    created_at,
    updated_at,
    current_year_max_balance,
    current_balance,
    current_tier,
    current_tier_started_at,
    current_tier_expires_at,
    points_to_next_tier,
    weekly_login_cooldown_at,
    last_activity_at,
    last_login_at,
    highest_reward,
    dbt_scd_id,
    dbt_updated_at,
    dbt_valid_from,
    dbt_valid_to

from source