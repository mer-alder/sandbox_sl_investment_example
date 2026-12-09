
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select benchmark_category
from analytics.dbt_malder.raw_benchmarks
where benchmark_category is null



  
  
      
    ) dbt_internal_test