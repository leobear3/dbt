
with lifecycle_events as (

    select
        account_id,
        lifecycle_state,
        event_time_mt

    from {{ ref('stg_account__lifecycle_events') }}

),

current_lifecycle as (

    select
        account_id,
        lifecycle_state as current_lifecycle_state,
        event_time_mt as latest_event_time_mt

    from lifecycle_events
    qualify row_number() over (
        partition by account_id
        order by event_time_mt desc
    ) = 1

)

select * from current_lifecycle