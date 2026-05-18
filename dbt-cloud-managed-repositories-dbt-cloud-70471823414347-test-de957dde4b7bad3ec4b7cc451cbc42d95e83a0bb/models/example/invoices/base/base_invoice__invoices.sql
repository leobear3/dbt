
with source as (

    select
        account_id,
        invoice_id,
        invoice_created_time,
        invoice_sent_time,
        amount,
        currency
    from {{ source('invoices', 'invoices') }}

)

select * from source