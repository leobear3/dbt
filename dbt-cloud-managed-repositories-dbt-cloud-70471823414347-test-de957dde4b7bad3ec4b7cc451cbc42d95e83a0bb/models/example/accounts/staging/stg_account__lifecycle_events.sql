
with source as (

    select
        account_id,
        event_time,
        lifecycle_state
    from {{ ref("base_account__lifecycle_events") }}

),

account_lifecycle_events as (

    select
        {{ dbt_utils.generate_surrogate_key(['account_id', 'lifecycle_state', 'event_time']) }} as account_lifecycle_event_key,
        account_id,
        datetime(event_time, 'America/Denver') as event_time_mt,
        lifecycle_state
    from source

)

select * from account_lifecycle_events