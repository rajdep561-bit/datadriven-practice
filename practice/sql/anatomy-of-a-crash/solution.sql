with t1 as (select 
  case
  when lower(err_type) like '%memory%' then 'memory'
  when lower(err_type) like '%timeout%' then 'timeout'
  else 'other'
  end
 as error_category ,count from err_tracks)
select error_category, count(*) as 'track_count'  from t1 group by error_category;
