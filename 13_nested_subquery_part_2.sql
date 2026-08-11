-- ------- SQL commands which allow Subquery!!!!!!!!!!!
-- SQL Query, Insert, Update, Delete

select * from employee

-- 1. INSERT: Insert data to employee table , make sure not insert duplicate records

-- COPY Table structure: 
-- CREATE TABLE employee_history (LIKE employee INCLUDING ALL);
CREATE TABLE employee_history AS SELECT * FROM employee WHERE 1 = 0; -- No indexes or constraints

insert into employee_history
select e.id, e.emp_name, e.email, e.age, e.salary, e.dept_id, e.mngr_id
from employee e join departments d
on e.dept_id=d.id
where not exists (select 1 from employee_history eh where eh.id=e.id) -- duplicate elimination condition

alter table employee_history add column location text

UPDATE employee_history
SET location = CASE
    WHEN id IN ('E1', 'E4', 'E6', 'E9') THEN 'Bangalore'
    ELSE 'Delhi'
END;


select * from employee
select * from employee_history


-- 2. UPDATE: give 10% increment to all employees in Bangalore location based on the max salary earned by an employee in each depth. [Optional: Only consider employees in employee_history table.]

UPDATE employee_history eh
SET salary = salary + (
    SELECT MAX(eh2.salary) * 0.10
    FROM employee_history eh2
    WHERE eh2.dept_id = eh.dept_id
)
WHERE eh.location = 'Bangalore'


-- 3. DELETE: Delete all the depts who do not have any employees.

create table depts_copy as select * from departments where 1=0

insert into depts_copy
select d.id, d.dept_name
from departments d
where not exists (select 1 from depts_copy dc where dc.id=d.id)

select * from depts_copy

----------------------------------------------------------------------------
delete from depts_copy dc where dc.dept_name = 
(select d.dept_name
from depts_copy d where d.id not in (select e.dept_id from employee e group by e.dept_id))





