{{ config(materialized='view') }}

select
    security_id,
    price_date,
    close_price,
    currency
from {{ ref('raw_security_prices') }}
