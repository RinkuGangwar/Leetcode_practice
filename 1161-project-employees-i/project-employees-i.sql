-- Write your PostgreSQL query statement below
select pd.project_id ,round((sum(emp.experience_years)::numeric/count(pd.employee_id)), 2) as average_years from Project pd left join Employee emp on pd.employee_id = emp.employee_id group by pd.project_id 
;