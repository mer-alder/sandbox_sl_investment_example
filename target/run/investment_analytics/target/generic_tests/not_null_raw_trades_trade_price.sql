
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select trade_price
from analytics.dbt_malder.raw_trades
where trade_price is null



  
  
      
    ) dbt_internal_test