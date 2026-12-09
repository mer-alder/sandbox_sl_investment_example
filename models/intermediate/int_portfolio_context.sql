{{ config(materialized='table') }}

select p.portfolio_id, p.account_id, p.benchmark_id, a.client_id, c.advisor_id
from {{ ref('stg_portfolios') }} p
join {{ ref('stg_accounts') }} a on p.account_id=a.account_id
join {{ ref('stg_clients') }} c on a.client_id=c.client_id
