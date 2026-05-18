
with source as (

    select
        account_id,
        country,
        city,
        region
    from {{ ref('base_account__geo') }}

),

accounts_geo as (

    select
        {{ dbt_utils.generate_surrogate_key(['account_id']) }} as account_key,
        account_id,
        lower(country) as country,
        lower(city) as city,
        lower(region) as region

    from source

)

select * from accounts_geo