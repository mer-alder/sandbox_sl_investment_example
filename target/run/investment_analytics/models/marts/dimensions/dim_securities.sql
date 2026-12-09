
  
    



create or replace transient  table analytics.dbt_malder.dim_securities
    
    
    
    
    as (

select * from analytics.dbt_malder.stg_securities
    )
;



  