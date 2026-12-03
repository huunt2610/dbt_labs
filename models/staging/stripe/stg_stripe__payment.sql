with CTE as (
    select
        id,
        orderid,
        paymentmethod,
        status,
        amount,
        created
    from {{ source('stripe', 'payment') }}
)
select
    id as payment_id,
    orderid as order_id,
    paymentmethod as payment_method,
    status as payment_status,
    -- amount is stored in cents, convert it to dollars
    amount / 100 as payment_amount,
    created as created_at    
from CTE