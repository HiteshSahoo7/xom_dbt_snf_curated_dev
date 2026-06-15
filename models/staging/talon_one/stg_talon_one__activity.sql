with source as (
    select * from {{ source('talon_one', 'TB_ACTIVITY') }}
)
select 
    ID as activity_id,
    transaction_uuid,
    program_id,
    campaign_id,
    created_at,
    type as activity_type,
    amount as loyalty_points,
    name as activity_name,
    start_date,
    expiry_date,
    lower(profile_integration_id) as profile_integration_id,
    subledger_id


 from source