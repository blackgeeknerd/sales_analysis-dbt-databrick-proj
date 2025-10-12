{{
  config(
    materialized = 'view',
    )
}}


Select 
    *
from
    --dbt_tut_dev.source.fact_sales
    {{ source('source', 'fact_sales')}}