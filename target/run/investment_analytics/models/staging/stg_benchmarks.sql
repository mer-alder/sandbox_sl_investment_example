
  create or replace   view analytics.dbt_malder.stg_benchmarks
  
  
  
  
  as (
    

select
    benchmark_id,
    benchmark_name,
    benchmark_category
from analytics.dbt_malder.raw_benchmarks
  );

