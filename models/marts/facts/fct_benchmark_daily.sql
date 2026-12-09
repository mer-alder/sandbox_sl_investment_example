{{ config(materialized='table') }}

select md5(concat_ws('|',benchmark_id::varchar,return_date::varchar)) as benchmark_daily_id, * from {{ ref('stg_benchmark_returns') }}
