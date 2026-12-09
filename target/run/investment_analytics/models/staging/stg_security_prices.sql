
  create or replace   view analytics.dbt_malder.stg_security_prices
  
  
  
  
  as (
    

select
    security_id,
    price_date,
    close_price,
    currency
from analytics.dbt_malder.raw_security_prices
  );

