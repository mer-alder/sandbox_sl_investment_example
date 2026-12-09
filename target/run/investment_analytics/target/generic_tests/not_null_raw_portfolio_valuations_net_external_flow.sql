
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select net_external_flow
from analytics.dbt_malder.raw_portfolio_valuations
where net_external_flow is null



  
  
      
    ) dbt_internal_test