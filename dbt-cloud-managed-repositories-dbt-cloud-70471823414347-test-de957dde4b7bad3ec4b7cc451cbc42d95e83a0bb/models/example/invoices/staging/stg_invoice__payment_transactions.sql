
with source as (

    select
        account_id,
        invoice_id,
        transaction_id,
        transaction_time,
        payment_method,
        amount,
        currency
    from {{ ref('base_invoice__payment_transactions') }}

),

payment_transactions as (

    select
        {{ dbt_utils.generate_surrogate_key(['transaction_id']) }} as transaction_key,
        account_id,
        invoice_id,
        transaction_id,
        datetime(transaction_time, 'America/Denver') as transaction_time_mt,
        cast(transaction_time as date) as transaction_date,
        payment_method,
        amount,
        currency,

        count(*) over (
            partition by invoice_id
        ) as payments_per_invoice

    from source

)

select * from payment_transactions