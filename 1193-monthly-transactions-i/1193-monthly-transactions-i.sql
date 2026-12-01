-- Write your PostgreSQL query statement below
-- with new as (select id, country, state,amount,transdate
-- from Transactions where state="approved"
-- group by country)
SELECT TO_CHAR(trans_date,'YYYY-MM') as month,country,count(*) as trans_count,count(*) filter(where state='approved') as approved_count,
sum(amount) as trans_total_amount,
coalesce(sum(amount)filter(where state='approved'),0) as approved_total_amount
from Transactions
group by country,month;