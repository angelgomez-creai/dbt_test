with source as (

    select * from {{ ref('bronze_sales_suppliers') }}

),

cleansed as (

    select
        supplierID as supplier_id,
        trim(name) as supplier_name,
        trim(ingredient) as ingredient,
        trim(continent) as continent,
        trim(city) as city,
        trim(district) as district,
        trim(size) as size,
        longitude,
        latitude,
        lower(trim(approved)) in ('y', 'yes', 'true', '1') as is_approved,
        _bronze_loaded_at
    from source
    where supplierID is not null

)

select * from cleansed
