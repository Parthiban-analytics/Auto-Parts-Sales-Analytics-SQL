select * from sales_orders so
select * from dealers 
select * from retail_customers 
select * from shipments 

select 
distinct so.order_status ,s.shipment_status 
from sales_orders so
left join shipments s on so.order_id =s.order_id  


with regiontab as(
select
so.channel,coalesce(d.region, rc.region) as region,
s.shipment_status
from sales_orders so
left join dealers d on d.dealer_id = so.dealer_id
left join retail_customers rc  on rc.customer_id = so.customer_id
left join shipments s on s.order_id =so.order_id  
where order_status in('Delivered', 'Shipped')
)
select r.channel,
r.region,count(*)as quantity,
count(*) filter (where shipment_status='Returned') as Returned_order,
round(count(*) filter (where shipment_status='Returned') * 100.0 / count(*),2)   as Returned_Pct,
count(*) filter (where shipment_status='Delayed') as delayed_orders,
round(count(*) filter (where shipment_status='Delayed')* 100.0 / count(*),2) as delayed_pct
from regiontab r
group by channel,region

