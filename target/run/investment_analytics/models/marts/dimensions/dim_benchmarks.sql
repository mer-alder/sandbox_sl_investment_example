
  
    



create or replace transient  table analytics.dbt_malder.dim_benchmarks
    
    
    
    
    as (

select * from analytics.dbt_malder.stg_benchmarks
    )
;



  