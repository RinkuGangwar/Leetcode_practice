-- Write your PostgreSQL query statement below
-- Write your PostgreSQL query statement below
select st.student_id , st.student_name, sb.subject_name, count(ex.student_id) as attended_exams from Students st
cross join Subjects sb
left join Examinations ex on ex.student_id = st.student_id and ex.subject_name = sb.subject_name
group by st.student_id, st.student_name, sb.subject_name
order by st.student_id asc, sb.subject_name;