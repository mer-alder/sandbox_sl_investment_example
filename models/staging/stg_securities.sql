{{ config(materialized='view') }}

select
    security_id,
    ticker,
    security_name,
    asset_class,
    sector,
    geography,
    currency
from {{ ref('raw_securities') }}
