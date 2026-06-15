with activity as (

    select
        date_key,
        sk_profile,
        activity_type,
        loyalty_points
    from {{ ref('fct_activity') }}

),

activity_agg as (

    select

        date_key,

        sk_profile,

        count(*) as activity_count,

        sum(
            case
                when upper(activity_type) = 'ADDITION'
                then loyalty_points
                else 0
            end
        ) as points_earned,

        sum(
            case
                when upper(activity_type) = 'SUBTRACTION'
                then abs(loyalty_points)
                else 0
            end
        ) as points_redeemed

    from activity

    group by
        date_key,
        sk_profile

),

achievement_agg as (

    select

        date_key,

        sk_profile,

        count(*) as achievement_count

    from {{ ref('fct_achievement') }}

    group by
        date_key,
        sk_profile

),

profile as (

    select

        sk_profile,

        profile_id,

        current_tier

    from {{ ref('dim_profile') }}

)

select

    a.date_key,

    a.sk_profile,

    p.profile_id,

    p.current_tier,

    a.activity_count,

    a.points_earned,

    a.points_redeemed,

    a.points_earned - a.points_redeemed as net_points,

    coalesce(ac.achievement_count,0) as achievement_count

from activity_agg a

left join achievement_agg ac
    on a.date_key = ac.date_key
    and a.sk_profile = ac.sk_profile

left join profile p
    on a.sk_profile = p.sk_profile