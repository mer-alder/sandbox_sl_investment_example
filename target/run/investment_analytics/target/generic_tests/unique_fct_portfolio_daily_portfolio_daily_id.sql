
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    portfolio_daily_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.fct_portfolio_daily
where portfolio_daily_id is not null
group by portfolio_daily_id
having count(*) > 1



  
  
      
    ) dbt_internal_test