
with invoice_payments as (

    select
        invoice_key,
        account_id,
        invoice_id,
        invoice_created_time_mt,
        invoice_sent_time_mt,
        invoice_created_date,
        invoice_amount,
        invoice_currency,
        invoice_amount_usd,
        country,
        city,
        region,
        sign_up_date,
        sign_up_platform,
        transaction_key,
        transaction_id,
        transaction_time_mt,
        transaction_date,
        payment_method,
        payment_amount,
        payment_currency,
        payment_amount_usd

    from {{ ref('trn_invoice__invoice_payments_usd') }}

)

select * from invoice_payments