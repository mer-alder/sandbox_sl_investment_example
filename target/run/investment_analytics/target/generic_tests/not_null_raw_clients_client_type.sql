
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select client_type
from analytics.dbt_malder.raw_clients
where client_type is null



  
  
      
    ) dbt_internal_test