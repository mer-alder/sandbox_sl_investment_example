
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select index_level
from analytics.dbt_malder.raw_benchmark_returns
where index_level is null



  
  
      
    ) dbt_internal_test