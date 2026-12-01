-- Write your PostgreSQL query statement below
with dailysales as(
    select visited_on,sum(amount) as amount 
    from customer group by visited_on
),
newsales as(
    select visited_on,sum(amount) over( order by visited_on
    rows between 6 preceding and current row) as amount,
    count(*) over( order by visited_on
    rows between 6 preceding and current row) as days_count
    from dailysales
)

select visited_on,amount,round(amount::Numeric/7,2) as average_amount
from newsales
where days_count=7
order by visited_on;