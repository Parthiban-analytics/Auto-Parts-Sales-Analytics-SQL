select * from sales_orders so 

select channel,
AVG(total_amount) as Avg_Order_value ,
count(order_id) as Order_volume
from sales_orders so
where so.order_status ='Delivered'
group by channel;