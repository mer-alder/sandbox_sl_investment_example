
  
    



create or replace transient  table analytics.dbt_malder.fct_benchmark_daily
    
    
    
    
    as (

select md5(concat_ws('|',benchmark_id::varchar,return_date::varchar)) as benchmark_daily_id, * from analytics.dbt_malder.stg_benchmark_returns
    )
;



  