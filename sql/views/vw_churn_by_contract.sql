create view vw_churn_by_contract as
select 
Contract,
Count(*) as Total_customers,
cast(avg(case when churn = 'yes' then 1.0 else 0 end)*100 as decimal(5,1)) as Churn_rate --finding churn rate in percent
from customers
group by Contract