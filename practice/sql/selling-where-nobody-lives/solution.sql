with t1 as (select status,region,profit from orders),
t2 as (select status,region,profit from t1 where (status='Shipped'  or status='Completed') and region is not NULL and profit >=1200.00),
t3 as (select region,profit from t2 group by region)
select region from t3;
