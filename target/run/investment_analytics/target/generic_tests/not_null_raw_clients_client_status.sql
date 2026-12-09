
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select client_status
from analytics.dbt_malder.raw_clients
where client_status is null



  
  
      
    ) dbt_internal_test