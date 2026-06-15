with source as (
        select * from {{ source('talon_one', 'TB_LOYALTY_REDEMPTION') }}
  ),
  renamed as (
      select
        CREATED_AT,
        SESSION_ID,
        PROFILE_ID,
        NAME,
        SESSION_INTEGRATION_ID,
        PROFILE_INTEGRATION_ID,
        TOTAL_REVENUE,
        POINTS,
        IS_LOCKED,
        REWARD_ID,
        REWARD_TYPE,
        LOCKED_UNTIL_AT,
        LOCKED_REASON,
        EFFECT_ID

      from source
  )
  select * from renamed
    