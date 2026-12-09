
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select commission_amount
from analytics.dbt_malder.raw_portfolio_valuations
where commission_amount is null



  
  
      
    ) dbt_internal_test