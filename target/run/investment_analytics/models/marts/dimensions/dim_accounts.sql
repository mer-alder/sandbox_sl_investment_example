
  
    



create or replace transient  table analytics.dbt_malder.dim_accounts
    
    
    
    
    as (

select * from analytics.dbt_malder.stg_accounts
    )
;



  