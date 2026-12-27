with t1 as (select category,region,amount,
  left(period,4) 
  as yr  from cost_allocs where left(period,4) in ('2024','2025')),
t2 as (select category,yr,sum(amount) as total_spend, sum(case when region='us-east-1' then amount else 0 end) as us_east_spend,count(*) as entry_count  from t1 group by category,yr)
select * from t2 ORDER BY total_spend DESC, category, yr;
