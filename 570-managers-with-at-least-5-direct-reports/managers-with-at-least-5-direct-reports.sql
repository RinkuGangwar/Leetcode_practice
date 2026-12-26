-- Write your PostgreSQL query statement below
select manager.name
from Employee report
inner join Employee manager
on
report.managerId = manager.id
group by manager.id, manager.name
having count(report.managerId)>=5; 