-- Write your PostgreSQL query statement below
select pdt.product_name,  sal.year, sal.price
from Sales as sal
left join Product as pdt
on sal.product_id = pdt.product_id;