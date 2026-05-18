
with invoice_items as (

    select
        invoice_key,
        invoice_id,
        account_id,
        invoice_created_time_mt,
        invoice_sent_time_mt,
        invoice_created_date,
        invoice_amount,
        currency,
        invoice_amount_usd,
        country,
        city,
        region,
        sign_up_date,
        sign_up_platform,
        invoice_item_key,
        invoice_item_id,
        service_type,
        line_item_amount,
        line_item_amount_usd

    from {{ ref('trn_invoice__line_items_usd') }}

)

select * from invoice_items