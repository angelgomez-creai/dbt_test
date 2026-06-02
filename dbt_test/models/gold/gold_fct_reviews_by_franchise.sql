select
    md5(concat_ws(
        '||',
        cast(franchise_id as string),
        cast(date_trunc('month', review_date) as string)
    )) as review_month_key,
    franchise_id,
    franchise_name,
    date_trunc('month', review_date) as review_month,
    count(*) as review_count,
    avg(review_length) as avg_review_length
from {{ ref('silver_int_franchise_reviews') }}
where franchise_id is not null
group by
    franchise_id,
    franchise_name,
    date_trunc('month', review_date)
