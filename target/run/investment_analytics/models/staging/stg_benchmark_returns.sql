
  create or replace   view analytics.dbt_malder.stg_benchmark_returns
  
  
  
  
  as (
    

select
    benchmark_id,
    return_date,
    daily_return,
    index_level
from analytics.dbt_malder.raw_benchmark_returns
  );

