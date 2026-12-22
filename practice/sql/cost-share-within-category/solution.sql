with t1 as (select alloc_id,category,amount,team_name from cost_allocs),
cleanup as (select * from t1 where category = 'compute' or category = 'network' or category = 'storage' ),
t2 as (select alloc_id,category,sum(amount) as amount,(amount/sum(amount) over (partition by category))*100.0 as pct_of_category from cleanup group by alloc_id)
select * from  t2  order by  category asc,pct_of_category desc;
