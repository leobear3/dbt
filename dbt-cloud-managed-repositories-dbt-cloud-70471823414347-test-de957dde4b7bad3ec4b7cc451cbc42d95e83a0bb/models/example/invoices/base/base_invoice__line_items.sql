
with source as (

    select
        invoice_id,
        id,
        service_type,
        amount
    from {{ source('invoices', 'line_items') }}

)

select * from source