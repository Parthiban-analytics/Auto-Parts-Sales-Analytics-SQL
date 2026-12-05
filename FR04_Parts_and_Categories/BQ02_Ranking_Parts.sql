select * from parts p 

select * from sales_order_lines sol 

select * from sales_orders so 

with revenue as(
select 
	p.part_id ,
	p.part_name,
	sum(sol.line_total ) as revenue
from parts p
join sales_order_lines sol on sol.part_id = p.part_id
join sales_orders so on so.order_id = sol.order_id and so.order_status ='Delivered'
group by p.part_id ,p.part_name
), ranking as(
select *,
	sum(revenue) over(order by revenue desc rows between unbounded preceding and current row ) as running_total,
	sum(revenue) over() as total,
	row_number() over(order by revenue desc) as ranking_revenue  
from revenue  
)
select ranking_revenue,part_id ,part_name,
round((running_total*100/nullif(total,0)),2) as cumulative_pct 
from ranking 
limit 100


