
with account_details as (

    select
        account_id,
        sign_up_date,
        sign_up_platform,
        country,
        city,
        region

    from {{ ref('mrt_account__details')}}

),

current_lifecycle as (

    select
        account_id,
        current_lifecycle_state,
        latest_event_time_mt

    from {{ ref('trn_account__lifecycle_current') }}

),

account_current_lifecycle as (

    select
        current_lifecycle.account_id,
        current_lifecycle.current_lifecycle_state,
        current_lifecycle.latest_event_time_mt,
        account_details.sign_up_date,
        account_details.sign_up_platform,
        account_details.country,
        account_details.city,
        account_details.region

    from current_lifecycle
    left join account_details
        on current_lifecycle.account_id = account_details.account_id

)

select * from account_current_lifecycle