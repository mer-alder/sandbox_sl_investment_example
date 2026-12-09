
  
    



create or replace transient  table analytics.dbt_malder.int_portfolio_context
    
    
    
    
    as (

select p.portfolio_id, p.account_id, p.benchmark_id, a.client_id, c.advisor_id
from analytics.dbt_malder.stg_portfolios p
join analytics.dbt_malder.stg_accounts a on p.account_id=a.account_id
join analytics.dbt_malder.stg_clients c on a.client_id=c.client_id
    )
;



  