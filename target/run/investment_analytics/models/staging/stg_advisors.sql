
  create or replace   view analytics.dbt_malder.stg_advisors
  
  
  
  
  as (
    

select
    advisor_id,
    advisor_name,
    region,
    team
from analytics.dbt_malder.raw_advisors
  );

