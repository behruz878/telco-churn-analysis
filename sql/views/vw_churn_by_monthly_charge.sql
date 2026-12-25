create view vw_churn_by_monthly_charge as
select 
case when MonthlyCharges < 30 then 'Under 30'
     when MonthlyCharges <60 then '30-59'
     when MonthlyCharges <90 then '60-89'
     else '90+' end 
     as MonthlyCharges_band,
count(*) as total_customers,
cast(avg(case when Churn = 'Yes' then 1.0 else 0 end)*100 as decimal (5,1)) as Churn_rate, --finding churn rate in percent
min(MonthlyCharges) as sorting_order
from customers
group by 
case when MonthlyCharges < 30 then 'Under 30'
     when MonthlyCharges <60 then '30-59'
     when MonthlyCharges <90 then '60-89'
     else '90+' end 