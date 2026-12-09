
  
    



create or replace transient  table analytics.dbt_malder.int_positions_valued
    
    
    
    
    as (

select p.*, s.close_price, round(p.quantity*s.close_price,2) as market_value,
 round(p.quantity*s.close_price-p.cost_basis,2) as unrealized_gain
from analytics.dbt_malder.stg_portfolio_positions p
join analytics.dbt_malder.stg_security_prices s on p.security_id=s.security_id and p.valuation_date=s.price_date
    )
;



  