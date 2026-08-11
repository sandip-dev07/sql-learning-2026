SELECT * FROM employee
SELECT * FROM projects
SELECT * FROM departments
SELECT * FROM managers
SELECT * FROM employee_projects

-- INNER JOIN: fetches only matching records in both tables based on the join condition.

-- 1. fetch the employee name and department name they belongs to: (inner join / join)
select e.emp_name, d.dept_name
from employee e join departments d 
on e.dept_id = d.id -- join based on specific column or condition (present on both table)


-- 2. fetch all the employee name and department name they belongs to: (left join)
-- left join = inner join + all remaining records from the left table
select e.emp_name, d.dept_name
from employee e left join departments d -- priority -> employee table
on e.dept_id = d.id


-- 3. fetch the employee name and all the department name they belongs to: (right join)
-- right join = inner join + all remaining records from the right table
select e.emp_name, d.dept_name
from employee e right join departments d -- priority -> departments table
on e.dept_id = d.id


-- 4. fetch the details of all the employees, their manager, their depts and the projects they work on.
-- key point : i need all employees (main table)
select e.emp_name, m.mngr_name, d.dept_name, p.proj_name
from employee e 
left join departments d on e.dept_id = d.id
left join managers m on m.id = e.mngr_id
left join employee_projects ep on ep.member_id=e.id 
left join projects p on p.id = ep.proj_id




