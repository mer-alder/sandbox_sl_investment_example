
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select annual_fee_rate
from analytics.dbt_malder.raw_portfolios
where annual_fee_rate is null



  
  
      
    ) dbt_internal_test