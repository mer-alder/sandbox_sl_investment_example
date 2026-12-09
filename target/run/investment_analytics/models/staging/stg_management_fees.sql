
  create or replace   view analytics.dbt_malder.stg_management_fees
  
  
  
  
  as (
    

select
    fee_id,
    portfolio_id,
    fee_date,
    fee_amount
from analytics.dbt_malder.raw_management_fees
  );

