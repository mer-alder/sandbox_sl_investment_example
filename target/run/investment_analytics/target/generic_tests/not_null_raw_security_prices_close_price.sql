
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select close_price
from analytics.dbt_malder.raw_security_prices
where close_price is null



  
  
      
    ) dbt_internal_test