with source as (

    select * from {{ ref('bronze_media_gold_reviews_chunked') }}

),

cleansed as (

    select
        cast(franchiseID as bigint) as franchise_id,
        review_date,
        trim(chunked_text) as chunked_text,
        chunk_id,
        review_uri,
        _bronze_loaded_at
    from source
    where franchiseID is not null

)

select * from cleansed
