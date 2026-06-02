select
    *,
    current_timestamp() as _bronze_loaded_at
from {{ source('bakehouse', 'sales_transactions') }}
