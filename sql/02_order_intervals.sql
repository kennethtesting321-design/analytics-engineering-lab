 WITH previous_order_dates as
( SELECT 
        id,
        user_id,
        order_date,
        status, 
        LAG (order_date) OVER (PARTITION BY user_id order by order_date, id ) as previous_order_date
    FROM raw_orders
)

SELECT
    id,
    user_id,
    order_date,
    status, 
    order_date - previous_order_date as days_since_last_order
    FROM previous_order_dates
    order by user_id,order_date;