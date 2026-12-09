
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select securities_market_value
from analytics.dbt_malder.raw_portfolio_valuations
where securities_market_value is null



  
  
      
    ) dbt_internal_test