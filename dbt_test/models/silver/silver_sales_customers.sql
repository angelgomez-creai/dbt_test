with source as (

    select * from {{ ref('bronze_sales_customers') }}

),

cleansed as (

    select
        customerID as customer_id,
        trim(first_name) as first_name,
        trim(last_name) as last_name,
        lower(trim(email_address)) as email_address,
        trim(phone_number) as phone_number,
        trim(address) as address,
        trim(city) as city,
        trim(state) as state,
        trim(country) as country,
        trim(continent) as continent,
        postal_zip_code,
        trim(gender) as gender,
        _bronze_loaded_at
    from source
    where customerID is not null

)

select * from cleansed
