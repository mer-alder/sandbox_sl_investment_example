
  
    



create or replace transient  table analytics.dbt_malder.dim_advisors
    
    
    
    
    as (

select * from analytics.dbt_malder.stg_advisors
    )
;



  