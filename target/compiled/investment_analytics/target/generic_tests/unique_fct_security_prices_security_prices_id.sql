
    
    

select
    security_prices_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.fct_security_prices
where security_prices_id is not null
group by security_prices_id
having count(*) > 1


