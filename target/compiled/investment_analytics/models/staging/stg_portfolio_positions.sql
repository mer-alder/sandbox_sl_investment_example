

select
    portfolio_id,
    security_id,
    valuation_date,
    quantity,
    cost_basis
from analytics.dbt_malder.raw_portfolio_positions