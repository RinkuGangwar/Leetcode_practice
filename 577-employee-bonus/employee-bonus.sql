-- Write your PostgreSQL query statement below
select em.name , bs.bonus from Employee em left join Bonus bs on em.empId = bs.empId where bonus < 1000 or bonus is null;