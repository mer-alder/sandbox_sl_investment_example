
    
    

select
    positions_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.fct_positions
where positions_id is not null
group by positions_id
having count(*) > 1


