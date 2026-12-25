select
case when tenure <= 12 then '0-12 months'
     when tenure <= 24 then '13-24 months'
     when tenure <=48 then '25-48 months'
     else '49+ months' end 
     as month_band,
count(*) as total_customers,
min(tenure) as sorting_order,
cast(avg(case when Churn = 'Yes' then 1.0 else 0 end)*100 as decimal (5,1)) as Churn_rate --finding churn rate in percent
from customers
group by 
case when tenure <= 12 then '0-12 months'
     when tenure <= 24 then '13-24 months'
     when tenure <=48 then '25-48 months'
     else '49+ months' end 
order by sorting_order