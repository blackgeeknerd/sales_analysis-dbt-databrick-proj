select *
    from 
    {# {{  source('source', 'bronze_sales')}} #}
    {{  ref("bronze_sales")}}
where gross_amount < 0 and net_amount < 0