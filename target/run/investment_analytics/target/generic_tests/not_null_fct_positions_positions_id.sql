
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select positions_id
from analytics.dbt_malder.fct_positions
where positions_id is null



  
  
      
    ) dbt_internal_test