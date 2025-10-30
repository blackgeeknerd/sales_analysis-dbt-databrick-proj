with returned_amount as 
(
    select 
        sales_id,
        product_sk,
        store_sk,
        refund_amount,
        return_reason
       
    from
        {{ ref("bronze_returns")}}
),
product as 
(
    select 
        product_sk,
        category
    from
        {{ ref("bronze_product")}}
),

joined as(
    select 
    returned_amount.sales_id,
    returned_amount.product_sk,
    returned_amount.store_sk,
    returned_amount.refund_amount,
    returned_amount.return_reason,
    product.product_sk,
    product.category
from
    returned_amount
join
    product on returned_amount.product_sk = product.product_sk

)

select 
    category,
    sum(refund_amount) as total_refund
from    
    joined
group by category
order by
    total_refund

