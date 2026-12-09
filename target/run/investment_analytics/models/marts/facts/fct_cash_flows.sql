
  
    



create or replace transient  table analytics.dbt_malder.fct_cash_flows
    
    
    
    
    as (

select f.*, p.account_id,p.client_id,p.advisor_id,p.benchmark_id
from analytics.dbt_malder.int_cash_flows_classified f join analytics.dbt_malder.int_portfolio_context p on f.portfolio_id=p.portfolio_id
    )
;



  