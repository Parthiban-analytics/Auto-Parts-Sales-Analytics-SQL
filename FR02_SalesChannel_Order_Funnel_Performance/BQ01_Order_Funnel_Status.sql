select * from sales_orders so 

select order_id,
case when order_status in('Confirmed','Shipped','Delivered') then 1 else 0 end as Confirm_order,
case when order_status in('Shipped','Delivered') then 1 else 0 end as Shipped_order,
case when order_status ='Delivered' then 1 else 0 end as Delivered_order,
case when order_status ='Cancelled' then 1 else 0 end as Cancelled_order
from sales_orders so 

with ordercount as(
	select order_id,
case when order_status in('Confirmed','Shipped','Delivered') then 1 else 0 end as Confirm_order,
case when order_status in('Shipped','Delivered') then 1 else 0 end as Shipped_order,
case when order_status ='Delivered' then 1 else 0 end as Delivered_order,
case when order_status ='Cancelled' then 1 else 0 end as Cancelled_order
from sales_orders so 
),
totalorders as(
	select 
count(order_id)as total_order,
sum(confirm_order) as confirmed_order,
sum(shipped_order) as shipped_order,
sum(delivered_order) as delivered_order, 
sum(cancelled_order) as cancelled_order
from ordercount
)
select stage, totals,pct
from totalorders 
	cross join lateral(
	values
	('total_Orders',total_order,100.0),
	('confrimed_Orders',confirmed_order,round(confirmed_order*100.0/nullif(total_order,0),2)),
	('Shipped_Orders',shipped_order,round(shipped_order*100.0/nullif(total_order,0),2)),
	('Delivered_Orders',delivered_order,round(delivered_order*100.0/nullif(total_order,0),2)),
	('Cancelled_Orders',cancelled_order,round(cancelled_order*100.0/nullif(total_order,0),2))
	) as metrics(Stage,Totals,pct)


