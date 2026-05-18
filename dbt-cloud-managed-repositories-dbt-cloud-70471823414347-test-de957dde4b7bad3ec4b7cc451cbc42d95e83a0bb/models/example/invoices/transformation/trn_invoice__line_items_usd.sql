
with invoices as (

    select
        invoice_key,
        account_id,
        invoice_id,
        invoice_created_time_mt,
        invoice_sent_time_mt,
        invoice_created_date,
        amount,
        currency,
        rate_to_usd,
        amount_usd,
        country,
        city,
        region,
        sign_up_date,
        sign_up_platform

    from {{ ref('trn_invoice__invoices_usd') }}

),

invoice_items as (

    select
        invoice_item_key,
        invoice_id,
        invoice_item_id,
        service_type,
        amount

    from {{ ref('stg_invoice__line_items') }}

),

invoices_invoice_items as (

    select
        invoices.invoice_key,
        invoices.invoice_id,
        invoices.account_id,
        invoices.invoice_created_time_mt,
        invoices.invoice_sent_time_mt,
        invoices.invoice_created_date,
        invoices.amount as invoice_amount,
        invoices.currency,
        invoices.amount_usd as invoice_amount_usd,
        invoices.country,
        invoices.city,
        invoices.region,
        invoices.sign_up_date,
        invoices.sign_up_platform,
        invoice_items.invoice_item_key,
        invoice_items.invoice_item_id,
        invoice_items.service_type,
        invoice_items.amount as line_item_amount,
        round(invoice_items.amount * invoices.rate_to_usd, 2) as line_item_amount_usd

    from invoices
    inner join invoice_items
        on invoices.invoice_id = invoice_items.invoice_id

)

select * from invoices_invoice_items