select * from warehouses w 

select * from sales_orders so

with utz as (
select  w.warehouse_id ,
w.warehouse_name,
w.capacity_units,
count(so.order_id) as total_dlv_orders,
round(count(so.order_id)*100./ nullif(w.capacity_units,0),2) as utilization
from warehouses w
join sales_orders so on so.warehouse_id = w.warehouse_id and so.order_status='Delivered'
group by w.warehouse_id ,
w.warehouse_id  ,
w.capacity_units 
)
select *,
rank() over(order by utilization desc) as rank
from utz 
