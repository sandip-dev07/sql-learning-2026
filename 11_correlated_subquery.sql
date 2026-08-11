-- Correlated Subquery: its a subquery is related to the outer query.

-- 1. find the employees in each department who earn more than the avg salary in that department.
select avg(salary)
from employee group by dept_id

select e.emp_name, e.salary, e.dept_id from employee e where salary > (select avg(salary)
from employee e2 where e2.dept_id=e.dept_id)

-- avoid correlated subquery if there are huge records in table, but still we can use it for diff use cases.

-- using JOINS:
SELECT e.emp_name, e.salary, e.dept_id
FROM employee e
JOIN (
    SELECT dept_id, AVG(salary) AS avg_salary
    FROM employee
    GROUP BY dept_id
) d
ON e.dept_id = d.dept_id
WHERE e.salary > d.avg_salary;


-- 2. find dept who dont have any employees.
select d.dept_name from departments d where not exists (select 1 from employee e where e.dept_id=d.id)

-- EXISTS only cares about: Does a row exist?
-- EXISTS doesn't care about the actual data you select.
-- It only asks:
-- Does this subquery return at least one row?

select 1 from employee e where e.dept_id='D2'
select 1 from employee e where e.dept_id='D20'

-- other way:
select d.dept_name from departments d where d.id not in (select e.dept_id from employee e)







