with franchises as (

    select * from {{ ref('gold_dim_franchises') }}

),

sales_rollups as (

    select
        franchise_id,
        sum(total_quantity) as lifetime_quantity,
        sum(total_revenue) as lifetime_revenue,
        sum(transaction_count) as lifetime_transactions,
        count(distinct sales_date) as active_sales_days,
        count(distinct product) as distinct_products_sold
    from {{ ref('gold_fct_sales_daily') }}
    group by franchise_id

),

review_rollups as (

    select
        franchise_id,
        sum(review_count) as monthly_review_count,
        avg(avg_review_length) as monthly_avg_review_length,
        count(distinct review_month) as months_with_reviews
    from {{ ref('gold_fct_reviews_by_franchise') }}
    group by franchise_id

)

select
    f.franchise_id,
    f.franchise_name,
    f.city,
    f.district,
    f.country,
    f.size,
    f.longitude,
    f.latitude,
    f.supplier_id,
    f.supplier_name,
    f.supplier_ingredient,
    f.supplier_is_approved,
    f.review_count,
    f.avg_review_length,
    coalesce(s.lifetime_quantity, 0) as lifetime_quantity,
    coalesce(s.lifetime_revenue, 0) as lifetime_revenue,
    coalesce(s.lifetime_transactions, 0) as lifetime_transactions,
    coalesce(s.active_sales_days, 0) as active_sales_days,
    coalesce(s.distinct_products_sold, 0) as distinct_products_sold,
    coalesce(r.monthly_review_count, 0) as total_reviews_in_monthly_facts,
    r.monthly_avg_review_length,
    coalesce(r.months_with_reviews, 0) as months_with_reviews
from franchises as f
left join sales_rollups as s
    on f.franchise_id = s.franchise_id
left join review_rollups as r
    on f.franchise_id = r.franchise_id
