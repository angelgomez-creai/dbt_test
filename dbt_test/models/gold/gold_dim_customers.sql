with customers as (

    select * from {{ ref('silver_sales_customers') }}

),

order_metrics as (

    select
        customer_id,
        count(*) as order_count,
        sum(total_price) as total_spend,
        min(transaction_at) as first_order_at,
        max(transaction_at) as last_order_at
    from {{ ref('silver_int_transactions_enriched') }}
    group by customer_id

)

select
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email_address,
    c.phone_number,
    c.address,
    c.city,
    c.state,
    c.country,
    c.continent,
    c.postal_zip_code,
    c.gender,
    coalesce(o.order_count, 0) as order_count,
    coalesce(o.total_spend, 0) as total_spend,
    o.first_order_at,
    o.last_order_at
from customers as c
left join order_metrics as o
    on c.customer_id = o.customer_id
