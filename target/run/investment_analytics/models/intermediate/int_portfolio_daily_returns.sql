
  
    



create or replace transient  table analytics.dbt_malder.int_portfolio_daily_returns
    
    
    
    
    as (

select v.*, b.daily_return as benchmark_daily_return,
 v.total_market_value-v.prior_market_value-v.net_external_flow as net_investment_gain,
 (v.total_market_value-v.prior_market_value-v.net_external_flow)/nullif(v.prior_market_value+v.net_external_flow,0) as estimated_daily_return
from analytics.dbt_malder.stg_portfolio_valuations v
join analytics.dbt_malder.int_portfolio_context p on v.portfolio_id=p.portfolio_id
join analytics.dbt_malder.stg_benchmark_returns b on p.benchmark_id=b.benchmark_id and v.valuation_date=b.return_date
    )
;



  