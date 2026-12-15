WITH orders_with_previous AS (
    SELECT
        user_id,
        order_date,
        LAG(order_date) OVER (PARTITION BY user_id ORDER BY order_date, id) AS previous_order_date
    FROM raw_orders
)

SELECT
    user_id,
    COUNT(*)                                        AS total_orders,
    COUNT(previous_order_date)                      AS gaps_measured,
    ROUND(AVG(order_date - previous_order_date), 1) AS avg_days_between_orders
FROM orders_with_previous
GROUP BY user_id
ORDER BY user_id;