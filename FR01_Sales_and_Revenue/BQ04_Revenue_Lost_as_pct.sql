select * from sales_orders so 

select date_trunc('month', order_date):: date as Date_of_Status,
SUM(total_amount) filter(where order_status='Delivered')as Booked_Revenue,
SUM(total_amount) filter(where order_status='Cancelled')as Cancelled_revenue ,
SUM(discount_amount) filter(where order_status='Delivered')as Discount_Revenue,
SUM(subtotal) filter(where order_status='Delivered')as Gross_Revenue
from sales_orders so 
group by date_of_status

with Revenue_table as(
	select date_trunc('month', order_date):: date as date_of_status,
SUM(total_amount) filter(where order_status='Delivered')as booked_revenue,
SUM(total_amount) filter(where order_status='Cancelled')as Cancelled_revenue ,
SUM(discount_amount) filter(where order_status='Delivered')as discount_revenue,
SUM(subtotal) filter(where order_status='Delivered')as gross_revenue
from sales_orders so 
group by date_of_status
)
select to_char(Date_of_Status,'dd-mm-yyyy') as date_of_status,
round((Cancelled_Revenue*100.0) / nullif((Booked_Revenue+Cancelled_revenue),0),2) as cancelled_Pct,
round((Discount_Revenue*100.0) / nullif(gross_revenue,0),2) as discount_Pct
from Revenue_table
order by date_of_status 
