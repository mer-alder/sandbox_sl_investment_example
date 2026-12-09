
    
    

select
    fee_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.fct_management_fees
where fee_id is not null
group by fee_id
having count(*) > 1


