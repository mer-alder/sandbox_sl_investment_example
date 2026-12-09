

select md5(concat_ws('|',security_id::varchar,price_date::varchar)) as security_prices_id, * from analytics.dbt_malder.stg_security_prices