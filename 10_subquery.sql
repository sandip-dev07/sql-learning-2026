
select * from employee


-- SUBQUERY: is q query which placed inside in another query

-- 1. find the employees who's salary is more than the avg salary earned by all employees
-- find the avg salary
-- filter the employees based on the above result.
 select avg(salary) avg_salary from employee -- 72800.000000000000
 
 select * from employee where salary > (select avg(salary) avg_salary from employee)
 
 select e.* from employee e join (select avg(salary) av_sal from employee) avg_sal
 on e.salary > avg_sal.av_sal
  

 
-- Types of Subquery:
-- 1. Scalar Subquery - it returns onlt 1 row & 1 col
-- 2. Mutli row Subquery - 1. subquery which returns mutiple col and mutiple row & 2. subquery which returns only 1 col and multiple rows
-- 3. Correlated Subquery - subquery which is placed inside another query
 
-- ------------------------------------------------------------------------------------------------------------

-- 2. find the employees who earn the highest salary in each department.
 
 -- That means we need to divide employees into groups based on department, and then calculate an aggregate (MAX) for each group.
 -- After grouping: (GROUP BY dept_id)
 -- D1 → {50K, 60K, 70K}
 -- D2 → {40K, 55K}
 
SELECT dept_id, MAX(salary)
FROM employee e
GROUP BY dept_id;


select * from employee
where (dept_id, salary) in  -- IN: compare mutliple column while '=': compare only one col
  (SELECT dept_id, MAX(salary)
  FROM employee e
  GROUP BY dept_id)

-- another way:
SELECT e.emp_name, e.dept_id, e.salary
FROM employee e
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employee e2
    WHERE e2.dept_id = e.dept_id
);
 
 
-- Solution:
SELECT 
    d.dept_name,
    e.emp_name,
    e.salary
FROM employee e
JOIN departments d 
    ON e.dept_id = d.id
WHERE (e.dept_id, e.salary) IN ( -- IN: compare mutliple column
    SELECT dept_id, MAX(salary) AS max_salary
    FROM employee
    GROUP BY dept_id
);



-- Single colum & mutliple row subquery:
-- 3. find dept who dont have any employees:
select * from departments 
where id not in 
(select dept_id from employee group by dept_id) -- single column


 
 
 