-- Write your PostgreSQL query statement below
(select u.name as results
from Users u
join MovieRating mt
on u.user_id=mt.user_id
group by u.name,u.user_id
order by count(rating) desc,name
limit 1)

union all

(select m.title as results
from MovieRating mt
join Movies m
on mt.movie_id=m.movie_id
where extract(year from created_at) =2020 and extract(month from created_at)=02 
group by m.title
order by avg(rating) desc,title
limit 1)