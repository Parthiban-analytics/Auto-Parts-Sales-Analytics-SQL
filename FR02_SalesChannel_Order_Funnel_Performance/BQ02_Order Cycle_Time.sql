SELECT * FROM sales_orders so 

select * from shipments s 
--Cross Check for Repeated values--
select order_id,
count(*)
from sales_orders 
group by order_id
having count(*)>1
--
with spdays as(
select  so.order_id, so.channel, so.order_date,
s.ship_date :: date, s.ship_date-so.order_date :: date as shipped_days
from sales_orders so 
left join shipments s on so.order_id = s.order_id 
where ship_date is not null
), dldays as(
	select  so.order_id, so.channel, so.order_date,
s.delivery_date :: date, s.delivery_date-so.order_date :: date as delivery_days
from sales_orders so 
left join shipments s on so.order_id = s.order_id 
where delivery_date is not null
)
select sp.channel, round(avg(sp.shipped_days),2) as shipped_days,
percentile_cont(0.5) within group (order by shipped_days) as Shipped_median , 
round(avg(dl.delivery_days),2) as delivery_days,
percentile_cont(0.5) within group (order by delivery_days) as delivery_median
from spdays sp
left join dldays dl on sp.order_id = dl.order_id  
group by sp.channel