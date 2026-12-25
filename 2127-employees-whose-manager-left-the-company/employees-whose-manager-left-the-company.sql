-- Write your PostgreSQL query statement below
select e.employee_id from Employees e
where e.manager_id is not null and e.salary < 30000 and  NOT EXISTS (
    SELECT 1
    FROM Employees m
    WHERE m.employee_id = e.manager_id
)
order by employee_id asc;