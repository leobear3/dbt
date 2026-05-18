
with lifecycle_events as (

    select
        account_id,
        lifecycle_state,
        event_time_mt,
        cast(event_time_mt as date)         as event_date,
        date_trunc(event_time_mt, month)    as event_month

    from {{ ref('stg_account__lifecycle_events') }}

),

account_details as (

    select
        account_id,
        sign_up_date,
        sign_up_platform,
        country,
        city,
        region

    from {{ ref('mrt_account__details')}}

),

account_lifecycle_events as (

    select
        lifecycle_events.account_id,
        lifecycle_events.lifecycle_state,
        lifecycle_events.event_time_mt,
        lifecycle_events.event_date,
        lifecycle_events.event_month,
        account_details.sign_up_date,
        account_details.sign_up_platform,
        account_details.country,
        account_details.city,
        account_details.region

    from lifecycle_events
    left join account_details
        on lifecycle_events.account_id = account_details.account_id

)

select * from account_lifecycle_events