
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    advisor_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.dim_advisors
where advisor_id is not null
group by advisor_id
having count(*) > 1



  
  
      
    ) dbt_internal_test