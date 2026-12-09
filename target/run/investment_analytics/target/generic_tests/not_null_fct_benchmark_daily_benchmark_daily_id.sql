
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select benchmark_daily_id
from analytics.dbt_malder.fct_benchmark_daily
where benchmark_daily_id is null



  
  
      
    ) dbt_internal_test