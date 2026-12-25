create view vw_churn_by_internet as
select 
InternetService,
count(*) as total_customers,
cast(avg(case when Churn = 'Yes' then 1.0 else 0 end)*100 as decimal(5,1)) as Churn_rate
from customers
group by InternetService