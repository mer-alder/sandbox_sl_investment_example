
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select tax_status
from analytics.dbt_malder.raw_accounts
where tax_status is null



  
  
      
    ) dbt_internal_test