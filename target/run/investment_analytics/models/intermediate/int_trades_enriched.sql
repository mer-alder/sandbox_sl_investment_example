
  
    



create or replace transient  table analytics.dbt_malder.int_trades_enriched
    
    
    
    
    as (

select *, iff(trade_type='Buy',trade_amount,0) as buy_amount,
 iff(trade_type='Sell',trade_amount,0) as sell_amount
from analytics.dbt_malder.stg_trades
    )
;



  