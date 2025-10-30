{% set inc_flag = 1%}
{% set last_load = 3 %}
 
{% set column_lists = ['sales_id', 'gross_amount', 'date_sk'] %} 

select 
        {% for col in column_lists %}
                {{col}}{% if not loop.last %}, {% endif %}
        {% endfor %}
from 
{{ ref("bronze_sales")}}

{% if inc_flag == 1 %}

    where date_sk > {{ last_load }}


{% endif %}