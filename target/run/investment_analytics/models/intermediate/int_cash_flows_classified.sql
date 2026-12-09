
  
    



create or replace transient  table analytics.dbt_malder.int_cash_flows_classified
    
    
    
    
    as (

select *, iff(flow_type='Deposit',amount,0) as deposit_amount,
 iff(flow_type='Withdrawal',amount,0) as withdrawal_amount,
 iff(flow_type='Deposit',amount,-amount) as net_flow_amount
from analytics.dbt_malder.stg_cash_flows
    )
;



  