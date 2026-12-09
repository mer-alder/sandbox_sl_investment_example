
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select quantity
from analytics.dbt_malder.raw_trades
where quantity is null



  
  
      
    ) dbt_internal_test