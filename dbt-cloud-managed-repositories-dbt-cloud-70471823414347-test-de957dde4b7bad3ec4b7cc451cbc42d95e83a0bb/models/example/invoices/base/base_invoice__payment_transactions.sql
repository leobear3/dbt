
with source as (

    select
        account_id,
        invoice_id,
        transaction_id,
        transaction_time,
        payment_method,
        amount,
        currency
    from {{ source('invoices', 'payment_transactions') }}

)

select * from source