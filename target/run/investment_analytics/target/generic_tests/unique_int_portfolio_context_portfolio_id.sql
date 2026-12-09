
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    portfolio_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.int_portfolio_context
where portfolio_id is not null
group by portfolio_id
having count(*) > 1



  
  
      
    ) dbt_internal_test