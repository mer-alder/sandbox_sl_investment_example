
  
    



create or replace transient  table analytics.dbt_malder.fct_portfolio_daily
    
    
    
    
    as (

select md5(concat_ws('|',f.portfolio_id::varchar,f.valuation_date::varchar)) as portfolio_daily_id,
 f.*, p.account_id,p.client_id,p.advisor_id,p.benchmark_id
from analytics.dbt_malder.int_portfolio_daily_returns f join analytics.dbt_malder.int_portfolio_context p on f.portfolio_id=p.portfolio_id
    )
;



  