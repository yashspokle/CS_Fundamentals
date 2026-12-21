# Write your MySQL query statement below
select round(sum(tiv_2016 ), 2) as tiv_2016
from Insurance 
where tiv_2015 in(
    select tiv_2015
    FROM Insurance
    GROUP BY tiv_2015
    HAVING COUNT(*) > 1
)
and (lat, lon) in(
    select lat, lon
    from Insurance 
    group by lat, lon
    having count(*) = 1
)