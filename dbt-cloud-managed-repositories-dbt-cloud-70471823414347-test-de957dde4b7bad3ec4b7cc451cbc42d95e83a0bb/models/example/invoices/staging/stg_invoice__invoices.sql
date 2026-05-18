
with source as (

    select
        account_id,
        invoice_id,
        invoice_created_time,
        invoice_sent_time,
        amount,
        currency
    from {{ ref('base_invoice__invoices') }}

),

invoices as (

    select
        {{ dbt_utils.generate_surrogate_key(['invoice_id']) }}  as invoice_key,
        account_id,
        invoice_id,
        datetime(invoice_created_time, 'America/Denver')        as invoice_created_time_mt,
        datetime(invoice_sent_time, 'America/Denver')           as invoice_sent_time_mt,
        cast(invoice_created_time as date)                      as invoice_created_date,
        cast(invoice_sent_time as date)                         as invoice_sent_date,
        amount,
        currency

    from source

)

select * from invoices