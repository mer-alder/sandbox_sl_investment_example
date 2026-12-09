
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select flow_type
from analytics.dbt_malder.raw_cash_flows
where flow_type is null



  
  
      
    ) dbt_internal_test