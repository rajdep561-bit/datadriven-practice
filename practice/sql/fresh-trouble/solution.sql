with t1 as (select DATE_FORMAT(first_at,'%Y-%m-%d') as error_date, 
  count(*) as error_count from err_tracks group by error_date),
  t2 as (select error_date,error_count,lag(error_count,1,NULL) over (order by error_date) as prev_count from t1)
select error_date,error_count,prev_count, (error_count-prev_count) as day_over_day_change from t2;
