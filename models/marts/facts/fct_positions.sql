{{ config(materialized='table') }}

select md5(concat_ws('|',f.portfolio_id::varchar,f.valuation_date::varchar,f.security_id::varchar)) as positions_id,
 f.*, p.account_id,p.client_id,p.advisor_id,p.benchmark_id
from {{ ref('int_positions_valued') }} f join {{ ref('int_portfolio_context') }} p on f.portfolio_id=p.portfolio_id
