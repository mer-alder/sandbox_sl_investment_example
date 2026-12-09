{{ config(materialized='table') }}

select f.*, p.account_id,p.client_id,p.advisor_id,p.benchmark_id
from {{ ref('int_trades_enriched') }} f join {{ ref('int_portfolio_context') }} p on f.portfolio_id=p.portfolio_id
