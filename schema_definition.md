# Catalog Samples — Schema Definition

## Tables

- `media_customer_reviews`
- `media_gold_reviews_chunked`
- `sales_customers`
- `sales_franchises`
- `sales_suppliers`
- `sales_transactions`

---

## media_customer_reviews

| Column | Type |
|--------|------|
| review | string |
| franchiseID | bigint |
| review_date | timestamp |
| new_id | int |

---

## media_gold_reviews_chunked

| Column | Type |
|--------|------|
| franchiseID | int |
| review_date | timestamp |
| chunked_text | string |
| chunk_id | string |
| review_uri | string |

---

## sales_customers

| Column | Type |
|--------|------|
| customerID | bigint |
| first_name | string |
| last_name | string |
| email_address | string |
| phone_number | string |
| address | string |
| city | string |
| state | string |
| country | string |
| continent | string |
| postal_zip_code | bigint |
| gender | string |

---

## sales_franchises

| Column | Type |
|--------|------|
| franchiseID | bigint |
| name | string |
| city | string |
| district | string |
| zipcode | string |
| country | string |
| size | string |
| longitude | double |
| latitude | double |
| supplierID | bigint |

---

## sales_suppliers

| Column | Type |
|--------|------|
| supplierID | bigint |
| name | string |
| ingredient | string |
| continent | string |
| city | string |
| district | string |
| size | string |
| longitude | double |
| latitude | double |
| approved | string |

---

## sales_transactions

| Column | Type |
|--------|------|
| transactionID | bigint |
| customerID | bigint |
| franchiseID | bigint |
| dateTime | timestamp |
| product | string |
| quantity | bigint |
| unitPrice | bigint |
| totalPrice | bigint |
| paymentMethod | string |
| cardNumber | bigint |
