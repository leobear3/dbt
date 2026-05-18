
with account_details as (

    select
        account_key,
        account_id,
        sign_up_date,
        sign_up_time_mt,
        sign_up_platform,
        country,
        city,
        region

    from {{ ref('trn_account__details') }}

)

select * from account_details