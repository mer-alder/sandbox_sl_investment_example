
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    cash_flow_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.int_cash_flows_classified
where cash_flow_id is not null
group by cash_flow_id
having count(*) > 1



  
  
      
    ) dbt_internal_test