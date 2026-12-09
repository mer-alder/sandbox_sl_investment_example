
  create or replace   view analytics.dbt_malder.stg_trades
  
  
  
  
  as (
    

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
from analytics.dbt_malder.raw_trades
  );

