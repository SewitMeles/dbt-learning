select
    order_id,
    customer_id,
    sum(p.amount) as amount

from {{ ref('stg_jaffle_shop_orders') }}
left join {{ ref('stg_stripe_payments') }} p
using (order_id)

group by order_id, customer_id