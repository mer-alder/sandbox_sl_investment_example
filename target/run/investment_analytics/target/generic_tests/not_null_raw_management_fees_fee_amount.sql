
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select fee_amount
from analytics.dbt_malder.raw_management_fees
where fee_amount is null



  
  
      
    ) dbt_internal_test