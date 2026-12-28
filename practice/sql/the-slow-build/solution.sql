with t1 as (select  transaction_date,total_amount,
  to_char(transaction_date,'YYYY-MM') as month from transactions 
  where transaction_date >= DATE '2026-01-01'
  AND transaction_date <  DATE '2027-01-01'),
  t2 as (select month,sum(total_amount) as monthly_revenue from t1 
    group by month)
  
select month,monthly_revenue,avg(monthly_revenue) over (order by month) as cummulative_avg  from t2 order by month;
