SELECT * FROM employee
SELECT * FROM projects
SELECT * FROM departments
SELECT * FROM managers
SELECT * FROM employee_projects
SELECT * FROM company

-- Right Join:
select m.mngr_name, d.dept_name
from departments d 
right join managers m on m.dept_id=d.id

-- Full Join: inner join + left join + right join
select e.emp_name, d.dept_name, m.mngr_name
from employee e
full join departments d on e.dept_id=d.id
full join managers m on m.id=e.mngr_id

-- Cross Join:  cant join two tables based on certain columns (no relation exists)
select e.emp_name, d.dept_name
from employee e
cross join departments d;


-- write a query to fetch the employee names and their corresponding dept name.
-- also make sure to display the company name and the company location corresponding to each employee.
select e.emp_name, d.dept_name, c.comp_name, c.location
from employee e join departments d on e.dept_id=d.id
cross join company c


-- Natural Join: (SQL automatically fetch results if there are any similer column exists in both table) // cross join
select e.emp_name, d.dept_name
from employee e
natural join departments d









