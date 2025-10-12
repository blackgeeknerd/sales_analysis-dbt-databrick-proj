Select 
    *
from
    --dbt_tut_dev.source.fact_sales
    {{ source('source', 'dim_customer')}}