with franchises as (

    select * from {{ ref('silver_sales_franchises') }}

),

suppliers as (

    select * from {{ ref('silver_sales_suppliers') }}

),

review_stats as (

    select
        franchise_id,
        count(*) as review_count,
        avg(review_length) as avg_review_length
    from {{ ref('silver_media_customer_reviews') }}
    group by franchise_id

)

select
    f.franchise_id,
    f.franchise_name,
    f.city,
    f.district,
    f.zipcode,
    f.country,
    f.size,
    f.longitude,
    f.latitude,
    f.supplier_id,
    s.supplier_name,
    s.ingredient as supplier_ingredient,
    s.is_approved as supplier_is_approved,
    coalesce(r.review_count, 0) as review_count,
    r.avg_review_length
from franchises as f
left join suppliers as s
    on f.supplier_id = s.supplier_id
left join review_stats as r
    on f.franchise_id = r.franchise_id
