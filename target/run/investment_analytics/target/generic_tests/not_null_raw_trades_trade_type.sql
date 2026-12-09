
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select trade_type
from analytics.dbt_malder.raw_trades
where trade_type is null



  
  
      
    ) dbt_internal_test