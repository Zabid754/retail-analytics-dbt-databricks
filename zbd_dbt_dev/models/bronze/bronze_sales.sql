/*select * 
from 
dbt_practice_dev.source.fact_sales*/
{{
    config(
        materialized = 'view'
    )
}}
select *
from {{ source('source', 'fact_sales') }}
