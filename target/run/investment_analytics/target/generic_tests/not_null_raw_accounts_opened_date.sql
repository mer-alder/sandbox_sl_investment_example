
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select opened_date
from analytics.dbt_malder.raw_accounts
where opened_date is null



  
  
      
    ) dbt_internal_test