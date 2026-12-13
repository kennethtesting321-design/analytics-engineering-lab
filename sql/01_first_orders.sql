with numbered_orders AS
(select 
id,
user_id,
order_date,
status,
ROW_NUMBER () OVER (PARTITION BY user_id order by order_date,id) as order_number
from raw_orders


)
select 
id,
user_id,
order_date,
status,
order_number
from numbered_orders
where order_number
=1
order by user_id; 