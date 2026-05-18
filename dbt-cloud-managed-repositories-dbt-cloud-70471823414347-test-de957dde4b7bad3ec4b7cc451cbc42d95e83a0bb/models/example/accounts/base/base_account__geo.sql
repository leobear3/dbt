
with source as (

    select
        account_id,
        country,
        city,
        region
    from {{ source('accounts', 'accounts_geo') }}

)

select * from source