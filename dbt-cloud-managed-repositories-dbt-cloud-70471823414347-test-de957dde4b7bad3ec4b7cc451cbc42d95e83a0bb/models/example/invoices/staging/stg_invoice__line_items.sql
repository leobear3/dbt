
with source as (

    select
        invoice_id,
        id,
        service_type,
        amount
    from {{ ref('base_invoice__line_items') }}

),

invoice_items as (

    select
        {{ dbt_utils.generate_surrogate_key(['id']) }}          as invoice_item_key,
        invoice_id,
        id                                                      as invoice_item_id,
        service_type,
        amount

    from source

)

select * from invoice_items