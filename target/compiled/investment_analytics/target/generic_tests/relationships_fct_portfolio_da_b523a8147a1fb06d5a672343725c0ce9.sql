
    
    

with child as (
    select advisor_id as from_field
    from analytics.dbt_malder.fct_portfolio_daily
    where advisor_id is not null
),

parent as (
    select advisor_id as to_field
    from analytics.dbt_malder.dim_advisors
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


