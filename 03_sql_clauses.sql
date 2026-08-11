-- fetch all data:
select * from employees
select * from employees order by id limit 10

select * from employees where dept='IT' and age >= 30
-- where in:
select * from employees where dept in ('HR', 'IT', 'Marketing')

select * from employees where age between 25 and 35 order by age asc

-- all distinct depts
select distinct dept from employees

-- find / search something
select  * from employees where email ilike '%it%'

-- concatenate
SELECT f_name || ' ' || l_name AS full_name FROM employees;

-- || : is the standard PostgreSQL string concatenation operator and is very common.
-- CONCAT() : is safer when some values may be NULL.