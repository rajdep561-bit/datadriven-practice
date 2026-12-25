with t1 as (select review_id,repo_name,author,reviewer,opened_at from code_reviews),
t2 as (select review_id,repo_name,author,
  (First_value(author) over(partition by repo_name order by  opened_at,review_id)) 
  as most_tenured_author  from t1)
select * from t2  order by repo_name,author,review_id;
