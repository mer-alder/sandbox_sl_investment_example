{{ config(materialized='view') }}

select
    portfolio_id,
    valuation_date,
    cash_balance,
    securities_market_value,
    total_market_value,
    net_external_flow,
    commission_amount,
    management_fee,
    prior_market_value
from {{ ref('raw_portfolio_valuations') }}
