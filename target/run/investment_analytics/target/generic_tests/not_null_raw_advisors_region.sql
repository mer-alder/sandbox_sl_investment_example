
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select region
from analytics.dbt_malder.raw_advisors
where region is null



  
  
      
    ) dbt_internal_test