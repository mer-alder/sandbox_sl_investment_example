
    
    

select
    benchmark_daily_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.fct_benchmark_daily
where benchmark_daily_id is not null
group by benchmark_daily_id
having count(*) > 1


