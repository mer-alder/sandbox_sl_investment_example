
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select investment_strategy
from analytics.dbt_malder.raw_portfolios
where investment_strategy is null



  
  
      
    ) dbt_internal_test