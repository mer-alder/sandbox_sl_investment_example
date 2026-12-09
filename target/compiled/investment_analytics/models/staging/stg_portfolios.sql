

select
    portfolio_id,
    account_id,
    benchmark_id,
    portfolio_name,
    investment_strategy,
    inception_date,
    annual_fee_rate,
    currency
from analytics.dbt_malder.raw_portfolios