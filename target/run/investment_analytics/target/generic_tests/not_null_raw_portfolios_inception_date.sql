
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select inception_date
from analytics.dbt_malder.raw_portfolios
where inception_date is null



  
  
      
    ) dbt_internal_test