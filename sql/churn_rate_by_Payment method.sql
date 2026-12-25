select 
PaymentMethod,
count(*) as  total_customers,
cast(avg(case when Churn = 'Yes' then 1.0 else 0 end)*100 as decimal(5,1)) as Churn_rate --finding churn rate in percent
from customers
group by PaymentMethod
order by Churn_rate desc