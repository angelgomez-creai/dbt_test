select
    t.transaction_id,
    t.customer_id,
    t.franchise_id,
    t.transaction_at,
    t.product,
    t.quantity,
    t.unit_price,
    t.total_price,
    t.payment_method,
    t.card_number,
    c.first_name as customer_first_name,
    c.last_name as customer_last_name,
    c.email_address as customer_email,
    c.country as customer_country,
    f.franchise_name,
    f.city as franchise_city,
    f.country as franchise_country,
    f.supplier_id,
    s.supplier_name,
    s.ingredient as supplier_ingredient,
    s.is_approved as supplier_is_approved,
    t._bronze_loaded_at
from {{ ref('silver_sales_transactions') }} as t
left join {{ ref('silver_sales_customers') }} as c
    on t.customer_id = c.customer_id
left join {{ ref('silver_sales_franchises') }} as f
    on t.franchise_id = f.franchise_id
left join {{ ref('silver_sales_suppliers') }} as s
    on f.supplier_id = s.supplier_id
