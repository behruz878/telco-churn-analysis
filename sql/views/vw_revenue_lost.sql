create view vw_revenue_lost as 
select 
sum(MonthlyCharges) as Total_monthly_charges,
sum(case when Churn = 'Yes' then MonthlyCharges else 0 end) as Lost_monthly_revenue,
cast(sum(case when Churn = 'Yes' then MonthlyCharges else 0 end)*100 / sum(MonthlyCharges) as decimal(5,1)) Lost_share
from customers