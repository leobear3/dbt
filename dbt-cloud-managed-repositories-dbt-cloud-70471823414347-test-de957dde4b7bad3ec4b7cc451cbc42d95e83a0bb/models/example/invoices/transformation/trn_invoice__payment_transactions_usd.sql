-- models/invoices/transform/trn_invoices__payments_fx.sql

with payments as (

    select
        transaction_key,
        account_id,
        invoice_id,
        transaction_id,
        transaction_time_mt,
        transaction_date,
        payment_method,
        amount,
        currency,
        payments_per_invoice

    from {{ ref('stg_invoice__payment_transactions') }}

),

fx_rates as (

    select
        observation_month,
        rate,
        base as base_currency,
        currency as target_currency

    from {{ ref('monthly_fx') }}

),

payments_usd as (

    select
        payments.transaction_key,
        payments.account_id,
        payments.invoice_id,
        payments.transaction_id,
        payments.transaction_time_mt,
        payments.transaction_date,
        payments.payment_method,
        payments.amount as payment_amount,
        payments.currency as payment_currency,
        payments.payments_per_invoice,
        fx_rates.rate as rate_to_usd,
        round(payments.amount * fx_rates.rate, 2) as payment_amount_usd

    from payments
    left join fx_rates
        on payments.currency = fx_rates.base_currency
        and date_trunc(payments.transaction_date, month) = fx_rates.observation_month

)

select * from payments_usd