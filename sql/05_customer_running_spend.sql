with order_payments AS(
    SELECT
        order_id,
        SUM(amount) as order_amount
    FROM raw_payments
    GROUP BY order_id),


orders_with_amount as (
    SELECT
        o.id as order_id,
        o.user_id,
        o.order_date,
        op.order_amount
    FROM raw_orders as o
        JOIN order_payments as op
        on o.id = op.order_id
        
)

SELECT
    order_id,
    user_id,
    order_date,
    order_amount,
    SUM(order_amount) OVER (PARTITION BY user_id ORDER BY order_date, order_id) AS running_spend
FROM orders_with_amount
ORDER BY user_id, order_date, order_id;