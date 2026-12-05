
create view rfm as
with t1 as(
select max(order_date):: date as last_date
from sales_orders so 
),t2 as(
select so.customer_id,
max(so.order_date)::date as current_date,
count(*) as frequency,
sum(total_amount) as monetory
from sales_orders so
group by so.customer_id 
order by so.customer_id 
),t3 as (
select t.customer_id ,
t1.last_date - t.current_date  as recency,
frequency,monetory
from t2 t
cross join t1
),rfm_s as(
select *,
	ntile(5) over(order by recency desc) as rscore,
	ntile(5) over(order by frequency asc) as fqscore,
	ntile(5) over(order by monetory asc) as mscore
	from t3
)
select customer_id ,
 rscore + fqscore + mscore as rfm_scoure,
 case 
 	when rscore =5 and fqscore =5 and mscore=5 then 'Champion'
 	when rscore>=4 and fqscore>=3 then 'Loyal'
 	when rscore >=2 and fqscore<=2 then 'Risk'
 	when rscore=1 and fqscore=1 then 'Lost'
 else 'intermediate'
 	end as segment
from rfm_s 
	
select * from rfm

select * from sales_orders so 

create view clm as
with main as(
select so.customer_id ,
sum(total_amount) as total_revenue,
count(*) as total_order,
(max(order_date)::date - min(order_date)::date)*1.0/100 as lifetime
from sales_orders so 
group by so.customer_id  
order by customer_id 
),apl as(
select customer_id,
	total_revenue *1.0 /nullif(total_order,0) as Aov,
	total_order *1.0 /nullif(lifetime,0) as perchase_frequncy,
	lifetime
from main
)
select customer_id ,
aov * perchase_frequncy * lifetime as clv
from apl

select * from
clm

select r.segment,
sum(c.clv),
avg(c.clv)
from rfm r
left join clm c on c.customer_id = r.customer_id
group by r.segment