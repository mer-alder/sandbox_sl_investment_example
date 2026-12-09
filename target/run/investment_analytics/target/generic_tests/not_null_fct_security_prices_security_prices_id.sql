
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select security_prices_id
from analytics.dbt_malder.fct_security_prices
where security_prices_id is null



  
  
      
    ) dbt_internal_test