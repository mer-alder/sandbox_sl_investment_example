
  create or replace   view analytics.dbt_malder.stg_clients
  
  
  
  
  as (
    

select
    client_id,
    advisor_id,
    client_name,
    client_type,
    region,
    wealth_segment,
    risk_tolerance,
    client_status
from analytics.dbt_malder.raw_clients
  );

