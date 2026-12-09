
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select cost_basis
from analytics.dbt_malder.raw_portfolio_positions
where cost_basis is null



  
  
      
    ) dbt_internal_test