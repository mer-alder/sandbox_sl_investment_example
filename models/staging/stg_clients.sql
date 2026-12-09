{{ config(materialized='view') }}

select
    client_id,
    advisor_id,
    client_name,
    client_type,
    region,
    wealth_segment,
    risk_tolerance,
    client_status
from {{ ref('raw_clients') }}
