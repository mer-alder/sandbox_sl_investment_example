{{ config(materialized='view') }}

select
    fee_id,
    portfolio_id,
    fee_date,
    fee_amount
from {{ ref('raw_management_fees') }}
