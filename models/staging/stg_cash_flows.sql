{{ config(materialized='view') }}

select
    cash_flow_id,
    portfolio_id,
    flow_date,
    flow_type,
    amount
from {{ ref('raw_cash_flows') }}
