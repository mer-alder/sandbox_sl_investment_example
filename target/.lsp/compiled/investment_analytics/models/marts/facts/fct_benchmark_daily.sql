

select md5(concat_ws('|',benchmark_id::varchar,return_date::varchar)) as benchmark_daily_id, * from analytics.dbt_malder.stg_benchmark_returns