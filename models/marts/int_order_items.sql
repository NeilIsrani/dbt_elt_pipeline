select
    line_items.order_item_key,
    line_items.partkey,
    line_items.linenumber,
    line_items.extended_price,
    orders.orderkey,
    orders.custkey,
    orders.orderdate,
    {{ discounted_amount('line_items.extended_price', 'line_items.discount') }} as discounted_amount
from {{ ref('stg_tpch_line_items') }} as line_items
join {{ ref('stg_tpch_orders') }} as orders
    on line_items.orderkey = orders.orderkey
order by orders.orderdate