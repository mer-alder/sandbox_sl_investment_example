
    
    

select
    advisor_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.raw_advisors
where advisor_id is not null
group by advisor_id
having count(*) > 1


