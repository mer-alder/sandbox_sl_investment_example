{{ config(materialized='table') }}

select md5(concat_ws('|',security_id::varchar,price_date::varchar)) as security_prices_id, * from {{ ref('stg_security_prices') }}
