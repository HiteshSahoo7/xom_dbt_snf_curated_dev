with source as (
        select * from {{ source('talon_one', 'TB_ACHIEVEMENT') }}
  ),
  renamed as (
      select
        PROFILE_ID,
        PROFILE_INTEGRATION_ID,
        STATUS,
        PROGRESS,
        STARTED_AT,
        ENDS_AT,
        ACHIEVEMENT_ID,
        NAME,
        TITLE,
        DESCRIPTION,
        CAMPAIGN_ID,
        TARGET


      from source
  )
  select * from renamed
    