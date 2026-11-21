with t1 as (select * from transactions where product_id is not null),
t2 as (select product_id,min(round(total_amount,3)) as base_price from t1 
group by product_id),
t3 as (select product_id,base_price, avg(base_price) over () as average from t2)
select product_id,base_price from t3 where base_price > average order by product_id;
