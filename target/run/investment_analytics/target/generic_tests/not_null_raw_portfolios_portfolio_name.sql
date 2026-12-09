
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select portfolio_name
from analytics.dbt_malder.raw_portfolios
where portfolio_name is null



  
  
      
    ) dbt_internal_test