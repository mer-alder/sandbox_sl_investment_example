
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select cash_balance
from analytics.dbt_malder.raw_portfolio_valuations
where cash_balance is null



  
  
      
    ) dbt_internal_test