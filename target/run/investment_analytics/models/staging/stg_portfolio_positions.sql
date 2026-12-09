
  create or replace   view analytics.dbt_malder.stg_portfolio_positions
  
  
  
  
  as (
    

select
    portfolio_id,
    security_id,
    valuation_date,
    quantity,
    cost_basis
from analytics.dbt_malder.raw_portfolio_positions
  );

