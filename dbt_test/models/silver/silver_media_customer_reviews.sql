with source as (

    select * from {{ ref('bronze_media_customer_reviews') }}

),

cleansed as (

    select
        review,
        cast(franchiseID as bigint) as franchise_id,
        review_date,
        new_id,
        length(review) as review_length,
        _bronze_loaded_at
    from source
    where franchiseID is not null

),

deduped as (

    select
        *,
        row_number() over (
            partition by franchise_id, review_date, new_id
            order by _bronze_loaded_at desc
        ) as _row_num
    from cleansed

)

select
    review,
    franchise_id,
    review_date,
    new_id,
    review_length,
    _bronze_loaded_at
from deduped
where _row_num = 1
