with source as (
        select * from {{ source('talon_one', 'TB_RECEIPT_SCAN') }}
  ),
  renamed as (
      select
        HEADER_ID,
        PROFILE_ID,
        PROFILE_INTEGRATION_ID,
        TOTAL,
        VENDOR,
        PROGRAM_ID,
        CAMPAIGN_ID,
        STATUS,
        POINTS_EARNED_PER_TRANSACTION,
        TRANSACTION_TIMESTAMP

      from source
  )
  select * from renamed
    