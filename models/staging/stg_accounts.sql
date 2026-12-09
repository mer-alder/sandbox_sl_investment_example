{{ config(materialized='view') }}

select
    account_id,
    client_id,
    account_type,
    tax_status,
    account_status,
    opened_date
from {{ ref('raw_accounts') }}
