
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select wealth_segment
from analytics.dbt_malder.raw_clients
where wealth_segment is null



  
  
      
    ) dbt_internal_test