{{ config(materialized='view') }}

select
    trade_id,
    portfolio_id,
    security_id,
    trade_date,
    trade_type,
    quantity,
    trade_price,
    trade_amount,
    commission_amount
from {{ ref('raw_trades') }}
