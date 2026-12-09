{{ config(materialized='view') }}

select
    portfolio_id,
    security_id,
    valuation_date,
    quantity,
    cost_basis
from {{ ref('raw_portfolio_positions') }}
