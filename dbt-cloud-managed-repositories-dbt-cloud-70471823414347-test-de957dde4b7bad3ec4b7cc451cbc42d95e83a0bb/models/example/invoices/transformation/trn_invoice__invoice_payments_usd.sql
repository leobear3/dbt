
with invoices_usd as (

    select
        invoice_key,
        account_id,
        invoice_id,
        invoice_created_time_mt,
        invoice_sent_time_mt,
        invoice_created_date,
        amount,
        currency,
        amount_usd,
        country,
        city,
        region,
        sign_up_date,
        sign_up_platform

    from {{ ref('trn_invoice__invoices_usd') }}

),

payments_usd as (

    select
        transaction_key,
        invoice_id,
        transaction_id,
        transaction_time_mt,
        transaction_date,
        payment_method,
        payment_amount,
        payment_currency,
        payments_per_invoice,
        rate_to_usd,
        payment_amount_usd

    from {{ ref('trn_invoice__payment_transactions_usd') }}

),

invoice_payments_usd as (

    select
        invoices_usd.invoice_key,
        invoices_usd.invoice_id,
        invoices_usd.account_id,
        invoices_usd.invoice_created_time_mt,
        invoices_usd.invoice_sent_time_mt,
        invoices_usd.invoice_created_date,
        invoices_usd.amount as invoice_amount,
        invoices_usd.currency as invoice_currency,
        invoices_usd.amount_usd as invoice_amount_usd,
        invoices_usd.country,
        invoices_usd.city,
        invoices_usd.region,
        invoices_usd.sign_up_date,
        invoices_usd.sign_up_platform,
        payments_usd.transaction_key,
        payments_usd.transaction_id,
        payments_usd.transaction_time_mt,
        payments_usd.transaction_date,
        payments_usd.payment_method,
        payments_usd.payment_amount,
        payments_usd.payment_currency,
        payments_usd.payment_amount_usd,
        payments_usd.payments_per_invoice

    from invoices_usd
    left join payments_usd
        on invoices_usd.invoice_id = payments_usd.invoice_id

)

select * from invoice_payments_usd