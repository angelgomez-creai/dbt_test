select
    r.review,
    r.franchise_id,
    r.review_date,
    r.new_id,
    r.review_length,
    f.franchise_name,
    f.city as franchise_city,
    f.country as franchise_country,
    f.supplier_id,
    r._bronze_loaded_at
from {{ ref('silver_media_customer_reviews') }} as r
left join {{ ref('silver_sales_franchises') }} as f
    on r.franchise_id = f.franchise_id
