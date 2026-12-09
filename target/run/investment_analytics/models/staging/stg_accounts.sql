
  create or replace   view analytics.dbt_malder.stg_accounts
  
  
  
  
  as (
    

select
    account_id,
    client_id,
    account_type,
    tax_status,
    account_status,
    opened_date
from analytics.dbt_malder.raw_accounts
  );

