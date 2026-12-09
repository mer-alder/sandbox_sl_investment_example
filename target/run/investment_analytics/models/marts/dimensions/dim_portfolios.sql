
  
    



create or replace transient  table analytics.dbt_malder.dim_portfolios
    
    
    
    
    as (

select * from analytics.dbt_malder.stg_portfolios
    )
;



  