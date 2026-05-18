
with invoices as (

    select
        invoice_key,
        account_id,
        invoice_id,
        invoice_created_time_mt,
        invoice_sent_time_mt,
        invoice_created_date,
        amount,
        currency
    from {{ ref('stg_invoice__invoices') }}

),

fx_rates as (

    select
        observation_month,
        rate,
        base as base_currency,
        currency as target_currency
    from {{ ref('monthly_fx') }}

),

account_details as (

    select
        account_id,
        country,
        city,
        region,
        sign_up_date,
        sign_up_platform
    from {{ ref('mrt_account__details') }}

),

invoices_usd as (

    select
        invoices.invoice_key,
        invoices.account_id,
        invoices.invoice_id,
        invoices.invoice_created_time_mt,
        invoices.invoice_sent_time_mt,
        invoices.invoice_created_date,
        invoices.amount,
        invoices.currency,
        round(invoices.amount * fx_rates.rate, 2) as amount_usd,
        fx_rates.rate as rate_to_usd,
        account_details.country,
        account_details.city,
        account_details.region,
        account_details.sign_up_date,
        account_details.sign_up_platform

    from invoices
    left join fx_rates
        on invoices.currency = fx_rates.base_currency
        and date_trunc(invoices.invoice_created_date, month) = fx_rates.observation_month
    left join account_details
        on invoices.account_id = account_details.account_id

)

select * from invoices_usd