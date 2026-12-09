
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select fee_date
from analytics.dbt_malder.raw_management_fees
where fee_date is null



  
  
      
    ) dbt_internal_test