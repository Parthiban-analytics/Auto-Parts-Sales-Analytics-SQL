select *from sales_orders so 
select * from dealers
select * from retail_customers 

select channel,
so.total_amount,
coalesce(dl.region,rc.region) as region
from sales_orders so
left join dealers dl on dl.dealer_id = so.dealer_id
left join retail_customers rc on rc.customer_id = so.customer_id

with chtable as(
select channel,
so.total_amount,
coalesce(dl.region,rc.region)as region
from sales_orders so
left join dealers dl on dl.dealer_id = so.dealer_id
left join retail_customers rc on rc.customer_id = so.customer_id
)
select
coalesce(region, 'Grand_Total') as region,
SUM(total_amount) filter(where channel='RETAIL') as retail,
SUM(total_amount) filter(where channel='ONLINE') as Online,
SUM(total_amount) filter(where channel='DEALER') as dealer,
SUM(total_amount) as Revenue
from chtable
group by rollup(region)
order by grouping(region),
retail desc  
