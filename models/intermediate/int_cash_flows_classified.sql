{{ config(materialized='table') }}

select *, iff(flow_type='Deposit',amount,0) as deposit_amount,
 iff(flow_type='Withdrawal',amount,0) as withdrawal_amount,
 iff(flow_type='Deposit',amount,-amount) as net_flow_amount
from {{ ref('stg_cash_flows') }}
