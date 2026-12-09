{{ config(materialized='view') }}

select
    benchmark_id,
    benchmark_name,
    benchmark_category
from {{ ref('raw_benchmarks') }}
