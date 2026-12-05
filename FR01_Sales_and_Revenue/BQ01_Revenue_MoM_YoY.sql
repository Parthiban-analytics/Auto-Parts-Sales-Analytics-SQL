SELECT * FROM sales_orders
select *,
date_trunc('month', order_date )::date FROM sales_orders

--Revenue--
select date_trunc('month', so.order_date )::DATE as month_start,
sum(total_amount) as Revenue
from sales_orders so 
group by month_start
order by  month_start

--Month spine--

select 
generate_series(
(select min(order_date) from sales_orders),
(select max(order_date) from sales_orders),
interval '1 month'
)::DATE

--Ctc--
with month_spine as(
select 
generate_series(      
(select min(order_date) from sales_orders),
(select max(order_date) from sales_orders),
interval '1 month'
)::DATE as monthsp
),
revenue_table as(
select date_trunc('month', so.order_date )::DATE as month_start,
sum(total_amount) as Revenue
from sales_orders so 
where so.order_status = 'Delivered'
group by month_start
order by  month_start
)
select to_char(ms.monthsp,'dd-mm-yyyy'),rn.revenue ,
	round(((rn.revenue-lag(rn.revenue) over(order by ms.monthsp))*100.0) /    
	nullif( (lag(rn.revenue) over(order by ms.monthsp)),0),2) as MoM_Growth,
	round(((rn.revenue-lag(rn.revenue,12) over(order by ms.monthsp))*100.0) /    
	nullif((lag(rn.revenue,12) over(order by ms.monthsp)),0),2) as YoY_Growth
from month_spine ms 
left join revenue_table rn on ms.monthsp = rn.month_start  
