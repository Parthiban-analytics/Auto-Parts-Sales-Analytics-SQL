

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
	ntile(5) over(order by monetory asc) as mscore,
	ntile(10) over(order by monetory asc) as decile_value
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
where decile_value =10
order by rfm_scoure 
	