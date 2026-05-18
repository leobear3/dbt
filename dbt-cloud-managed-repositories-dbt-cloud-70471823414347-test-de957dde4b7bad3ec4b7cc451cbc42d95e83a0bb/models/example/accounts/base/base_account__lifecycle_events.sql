
with source as (

    select
        account_id,
        event_time,
        lifecycle_state
    from {{ source('accounts', 'lifecycle_events') }}

)

select * from source