SELECT * FROM employees

-- COUNT no of employees
select count(id) as total_emp from employees

-- SUM salaries:
select sum(salary) from employees

-- groub by:
select dept, sum(salary) as dept_salary from employees group by dept order by dept_salary

-- find highest salary among all employees:
select * from employees order by salary desc limit 1



-- Group By : Create groups of rows based on one or more columns.

-- Q1. How many employees are in each department?
SELECT dept_id, COUNT(*)
FROM employee
GROUP BY dept_id;

