
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select portfolio_daily_id
from analytics.dbt_malder.fct_portfolio_daily
where portfolio_daily_id is null



  
  
      
    ) dbt_internal_test