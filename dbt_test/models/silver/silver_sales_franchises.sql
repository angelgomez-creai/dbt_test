with source as (

    select * from {{ ref('bronze_sales_franchises') }}

),

cleansed as (

    select
        franchiseID as franchise_id,
        trim(name) as franchise_name,
        trim(city) as city,
        trim(district) as district,
        trim(zipcode) as zipcode,
        trim(country) as country,
        trim(size) as size,
        longitude,
        latitude,
        supplierID as supplier_id,
        _bronze_loaded_at
    from source
    where franchiseID is not null

)

select * from cleansed
