
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select valuation_date
from analytics.dbt_malder.raw_portfolio_valuations
where valuation_date is null



  
  
      
    ) dbt_internal_test