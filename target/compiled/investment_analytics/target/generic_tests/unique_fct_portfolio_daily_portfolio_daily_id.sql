
    
    

select
    portfolio_daily_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.fct_portfolio_daily
where portfolio_daily_id is not null
group by portfolio_daily_id
having count(*) > 1


