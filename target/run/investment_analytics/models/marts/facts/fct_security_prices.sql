
  
    



create or replace transient  table analytics.dbt_malder.fct_security_prices
    
    
    
    
    as (

select md5(concat_ws('|',security_id::varchar,price_date::varchar)) as security_prices_id, * from analytics.dbt_malder.stg_security_prices
    )
;



  