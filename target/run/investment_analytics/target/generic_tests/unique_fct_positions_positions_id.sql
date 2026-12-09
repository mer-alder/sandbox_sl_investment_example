
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    positions_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.fct_positions
where positions_id is not null
group by positions_id
having count(*) > 1



  
  
      
    ) dbt_internal_test