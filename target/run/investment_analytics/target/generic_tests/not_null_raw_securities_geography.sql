
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select geography
from analytics.dbt_malder.raw_securities
where geography is null



  
  
      
    ) dbt_internal_test