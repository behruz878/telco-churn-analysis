select
count(*) as total_customers, 
sum(case when Churn = 'Yes' then 1 else 0 end)  as left_members,
cast(avg(case when Churn = 'Yes' then 1.0 else 0 end)*100 as decimal (5,1)) as Churn_rate --finding churn rate in percent
from customers
