select * from sales_orders so

select * from retail_customers

with t1 as(
select 
generate_series(
	(select MIN(signup_date) from retail_customers),
	(select max(order_date) from sales_orders),
	interval '1month'
):: date as cohort_month,
(select max(order_date) from sales_orders):: date as last_date
),
t2 as(
select *,
(extract('year' from last_date) - extract('year' from cohort_month)) *12 +
(extract('month' from last_date) - extract('month' from cohort_month)) as total_months
from t1
),
t3 as(
select cohort_month,
 generate_series(1, total_months) as signup_since,
rc.customer_id
from t2 
left join retail_customers rc on cohort_month = date_trunc('month', rc.signup_date)
),
t4 as(
select *,
count(customer_id) over(partition by cohort_month,signup_since) as cohort_customers
from t3
), t5 as(
select t.*,
 count(so.*) as Total
from t4 t
left join sales_orders so on date_trunc('month',so.order_date) = cohort_month + interval '1 month' * (signup_since - 1)
and so.customer_id= t.customer_id
group by t.cohort_month,t.signup_since,t.customer_id,t.cohort_customers
),t6 as (
select cohort_month,
signup_since,
cohort_customers,
count(customer_id) as retained_customers
from t5
where total !=0
group by cohort_month,
signup_since,
cohort_customers
order by cohort_month,
signup_since,
cohort_customers
)
select cohort_month,
signup_since,
round((retained_customers *100.0 / nullif(cohort_customers,0)),2) as retained_customers_pct
from t6
order by cohort_month,
signup_since