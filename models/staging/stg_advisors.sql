{{ config(materialized='view') }}

select
    advisor_id,
    advisor_name,
    region,
    team
from {{ ref('raw_advisors') }}
