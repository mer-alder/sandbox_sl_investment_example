
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select account_status
from analytics.dbt_malder.raw_accounts
where account_status is null



  
  
      
    ) dbt_internal_test