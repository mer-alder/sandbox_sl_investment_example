
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select quantity
from analytics.dbt_malder.raw_portfolio_positions
where quantity is null



  
  
      
    ) dbt_internal_test