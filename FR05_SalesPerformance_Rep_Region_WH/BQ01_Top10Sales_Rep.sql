select * from employees e 

select * from sales_orders so 

with revenue as(
select e.employee_id ,
	e.first_name ||' '|| e.last_name as name,
	sum(so.total_amount) as revenue
from employees e 
join sales_orders so on e.employee_id = so.employee_id and so.order_status ='Delivered'
group by e.employee_id ,name 
), ranking as(
select *,
dense_rank() over(order by revenue desc)as rank
from revenue 
)
select *
from ranking
where rank<=10 
order by rank,employee_id