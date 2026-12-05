select * from sales_orders so 

select distinct order_status
from sales_orders so 

select channel,
count(*) as quantity,
count(*) filter (where order_status in ('Confirmed','Delivered','Shipped') ) as Converted_orders,
round(count(*) filter (where order_status in ('Confirmed','Delivered','Shipped') )*100.0 / count(*),2) as Converted_rates,
count(*) filter (where order_status ='Cancelled') as Cancelled_orders,
round(count(*) filter (where order_status ='Cancelled')*100.0 / count(*),2) as Cancelled_rates
from sales_orders
group by channel
