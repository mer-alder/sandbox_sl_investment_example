
  
    



create or replace transient  table analytics.dbt_malder.metricflow_time_spine
    
    
    
    
    as (

select dateadd(day, row_number() over(order by seq4())-1, '2024-01-01'::date)::date as date_day
from table(generator(rowcount => 1096))
    )
;



  