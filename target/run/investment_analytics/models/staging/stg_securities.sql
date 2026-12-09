
  create or replace   view analytics.dbt_malder.stg_securities
  
  
  
  
  as (
    

select
    security_id,
    ticker,
    security_name,
    asset_class,
    sector,
    geography,
    currency
from analytics.dbt_malder.raw_securities
  );

