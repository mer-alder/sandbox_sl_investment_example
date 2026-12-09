
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select security_name
from analytics.dbt_malder.raw_securities
where security_name is null



  
  
      
    ) dbt_internal_test