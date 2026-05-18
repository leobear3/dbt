
with source as (

    select
        id,
        sign_up_time,
        sign_up_platform
    from {{ ref('base_account__signups') }}

),

account_signups as (

    select
        {{ dbt_utils.generate_surrogate_key(['id']) }} as account_key,
        id as account_id,
        cast(sign_up_time as date) as sign_up_date,
        datetime(sign_up_time, 'America/Denver') as sign_up_time_mt,
        lower(sign_up_platform) as sign_up_platform

    from source

)

select * from account_signups