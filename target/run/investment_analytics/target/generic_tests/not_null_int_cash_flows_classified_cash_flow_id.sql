
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select cash_flow_id
from analytics.dbt_malder.int_cash_flows_classified
where cash_flow_id is null



  
  
      
    ) dbt_internal_test