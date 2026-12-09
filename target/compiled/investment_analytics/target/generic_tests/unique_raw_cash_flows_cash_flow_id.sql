
    
    

select
    cash_flow_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.raw_cash_flows
where cash_flow_id is not null
group by cash_flow_id
having count(*) > 1


