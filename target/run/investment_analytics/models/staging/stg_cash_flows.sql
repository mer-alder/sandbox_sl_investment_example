
  create or replace   view analytics.dbt_malder.stg_cash_flows
  
  
  
  
  as (
    

select
    cash_flow_id,
    portfolio_id,
    flow_date,
    flow_type,
    amount
from analytics.dbt_malder.raw_cash_flows
  );

