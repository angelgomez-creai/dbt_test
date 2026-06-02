with source as (

    select * from {{ ref('bronze_sales_transactions') }}

),

cleansed as (

    select
        transactionID as transaction_id,
        customerID as customer_id,
        franchiseID as franchise_id,
        dateTime as transaction_at,
        trim(product) as product,
        quantity,
        cast(unitPrice as decimal(18, 2)) as unit_price,
        cast(totalPrice as decimal(18, 2)) as total_price,
        trim(paymentMethod) as payment_method,
        cardNumber as card_number,
        _bronze_loaded_at
    from source
    where transactionID is not null
        and customerID is not null
        and franchiseID is not null

)

select * from cleansed
