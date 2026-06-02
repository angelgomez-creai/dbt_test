select
    md5(concat_ws(
        '||',
        cast(cast(transaction_at as date) as string),
        cast(franchise_id as string),
        product
    )) as sales_daily_key,
    cast(transaction_at as date) as sales_date,
    franchise_id,
    franchise_name,
    product,
    sum(quantity) as total_quantity,
    sum(total_price) as total_revenue,
    count(*) as transaction_count
from {{ ref('silver_int_transactions_enriched') }}
group by
    cast(transaction_at as date),
    franchise_id,
    franchise_name,
    product
