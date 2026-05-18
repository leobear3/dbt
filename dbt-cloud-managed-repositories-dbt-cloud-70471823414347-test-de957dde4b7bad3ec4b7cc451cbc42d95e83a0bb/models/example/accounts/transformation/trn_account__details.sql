
with account_signups as (

    select
        account_key,
        account_id,
        sign_up_date,
        sign_up_time_mt,
        sign_up_platform

    from {{ ref('stg_account__signups') }}

),

account_geo as (

    select
        account_key,
        account_id,
        country,
        city,
        region

    from {{ ref('stg_account__geo') }}

),

account_details as (

    select
        account_signups.account_key,
        account_signups.account_id,
        account_signups.sign_up_date,
        account_signups.sign_up_time_mt,
        account_signups.sign_up_platform,
        account_geo.country,
        account_geo.city,
        account_geo.region

    from account_signups
    left join account_geo
        on account_signups.account_key = account_geo.account_key

)

select * from account_details