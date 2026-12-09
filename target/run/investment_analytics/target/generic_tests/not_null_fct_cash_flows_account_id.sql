
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select account_id
from analytics.dbt_malder.fct_cash_flows
where account_id is null



  
  
      
    ) dbt_internal_test