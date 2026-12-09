
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select risk_tolerance
from analytics.dbt_malder.raw_clients
where risk_tolerance is null



  
  
      
    ) dbt_internal_test