with receipt_metrics as (

    select

        sk_profile,

        count(distinct header_id) as order_count,

        sum(total) as total_spend,

        avg(total) as avg_order_value,

        min(transaction_timestamp) as first_order_date,

        max(transaction_timestamp) as latest_order_date

    from {{ ref('fct_receipt') }}

    group by sk_profile

),
activity_metrics as (

    select

        sk_profile,

        count(*) as activity_count,

        sum(loyalty_points) as total_points_activity

    from {{ ref('fct_activity') }}

    group by sk_profile

),
achievement_metrics as (

    select

        sk_profile,

        count(*) as achievement_count

    from {{ ref('fct_achievement') }}

    group by sk_profile

),
current_profile as (

    select *

    from {{ ref('dim_profile') }}

    where is_current = 'TRUE'

),
final as (

    select

        p.sk_profile,

        p.profile_id,

        p.first_name,

        p.last_name,

        p.email_id,

        p.city,

        p.country,

        p.current_tier,

        p.loyalty_joined_at,

        coalesce(r.order_count,0) as order_count,

        coalesce(r.total_spend,0) as total_spend,

        coalesce(r.avg_order_value,0) as avg_order_value,

        r.first_order_date,

        r.latest_order_date,

        coalesce(a.activity_count,0) as activity_count,

        coalesce(a.total_points_activity,0) as total_points_activity,

        coalesce(ac.achievement_count,0) as achievement_count

    from current_profile p

    left join receipt_metrics r
        on p.sk_profile = r.sk_profile

    left join activity_metrics a
        on p.sk_profile = a.sk_profile

    left join achievement_metrics ac
        on p.sk_profile = ac.sk_profile

)

select *
from final