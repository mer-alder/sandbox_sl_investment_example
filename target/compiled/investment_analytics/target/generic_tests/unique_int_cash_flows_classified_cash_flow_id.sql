
    
    

select
    cash_flow_id as unique_field,
    count(*) as n_records

from analytics.dbt_malder.int_cash_flows_classified
where cash_flow_id is not null
group by cash_flow_id
having count(*) > 1


