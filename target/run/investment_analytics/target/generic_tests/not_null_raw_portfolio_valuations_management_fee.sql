
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select management_fee
from analytics.dbt_malder.raw_portfolio_valuations
where management_fee is null



  
  
      
    ) dbt_internal_test