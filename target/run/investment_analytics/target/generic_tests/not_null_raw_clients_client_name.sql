
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select client_name
from analytics.dbt_malder.raw_clients
where client_name is null



  
  
      
    ) dbt_internal_test