{{ config(materialized='table') }}

select * from {{ ref('stg_advisors') }}
