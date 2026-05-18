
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
        transaction_id,
        transaction_time_mt,
        transaction_date,
        payment_method,
        payment_amount,
        payment_currency,
        payment_amount_usd,
        payments_per_invoice

    from {{ ref('trn_invoice__invoice_payments_usd') }}

),

aggregated as (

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
        sum(payment_amount)                                              as total_payment_amount,
        sum(payment_amount_usd)                                          as total_payment_amount_usd,
        count(transaction_id)                                            as payment_count,
        min(transaction_date)                                            as first_payment_date,
        max(transaction_date)                                            as last_payment_date,
        round(invoice_amount_usd - sum(payment_amount_usd), 2)          as outstanding_balance_usd,
        round(invoice_amount_usd - sum(payment_amount_usd), 2) = 0      as is_fully_paid

    from invoice_payments
    group by 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14

)

select * from aggregated