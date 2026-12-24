-- Write your PostgreSQL query statement below
select unique_id, emp.name
from Employees as emp
left join EmployeeUNI as emun
on emp.id = emun.id;