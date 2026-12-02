-- Write your PostgreSQL query statement below
with cte as (select turn,person_id,person_name,weight,sum(weight) over(order by turn) as total_weight
from Queue
order by turn)
select person_name from cte
where total_weight <=1000
order by total_weight desc
limit 1
;