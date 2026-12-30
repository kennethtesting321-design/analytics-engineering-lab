WITH orders_with_payments AS (
    SELECT
        o.id AS order_id,         
        o.user_id,
        o.order_date,
        o.status,
        p.id AS payment_id,       
        p.payment_method,
        p.amount
    FROM raw_orders AS o
    JOIN raw_payments AS p
        ON o.id = p.order_id      
)

SELECT
    COUNT(*)                 AS joined_rows,
    COUNT(DISTINCT order_id) AS distinct_orders,
    SUM(amount)              AS total_paid
FROM orders_with_payments;