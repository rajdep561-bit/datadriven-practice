with t1 as (select svc_name,case 
  when extract( YEAR from deploy_at) = '2025' then 1
 else 0 
  end as cnt_2025,
  case 
  when extract(year from deploy_at) = '2026' then 1
  else 0
  end as cnt_2026
  from deploy_logs where deploy_at>='2025-01-01' and deploy_at<='2026-12-31'),
t2 as (select svc_name,sum(cnt_2025) as _2025,sum(cnt_2026) as _2026 from t1 group by svc_name)
select svc_name, (_2026 - _2025) as deploy_growth from t2 order by deploy_growth desc limit 1;
