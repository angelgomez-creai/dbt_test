select
    *,
    current_timestamp() as _bronze_loaded_at
from {{ source('bakehouse', 'media_gold_reviews_chunked') }}
