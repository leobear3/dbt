
with source as (

    select
        id,
        sign_up_time,
        sign_up_platform
    from {{ source('accounts', 'accounts') }}

)

select * from source