
    
    

select
    account_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.raw_accounts
where account_id is not null
group by account_id
having count(*) > 1


