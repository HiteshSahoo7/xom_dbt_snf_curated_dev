with date_spine as (

    {{
        dbt_utils.date_spine(
            datepart="day",
            start_date="cast('2020-01-01' as date)",
            end_date="cast('2035-12-31' as date)"
        )
    }}

)

select

    to_number(
        to_char(date_day,'YYYYMMDD')
    ) as date_key,

    date_day,

    day(date_day) as day_of_month,

    dayofweek(date_day) as day_of_week,

    dayname(date_day) as day_name,

    week(date_day) as week_number,

    month(date_day) as month_number,

    monthname(date_day) as month_name,

    quarter(date_day) as quarter,

    year(date_day) as year,

    case
        when dayofweek(date_day) in (0,6)
        then true
        else false
    end as is_weekend,

    year(date_day) as fiscal_year,

    quarter(date_day) as fiscal_quarter

from date_spine

where date_day <= '2035-12-31'