{{ config(materialized='view') }}

select
    benchmark_id,
    return_date,
    daily_return,
    index_level
from {{ ref('raw_benchmark_returns') }}
