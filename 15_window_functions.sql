-- A window function in SQL lets you perform calculations across a group of rows without collapsing them into one row.
-- RANK, DENSE RANK, ROW NUMBER, LEAD, LAG

select * from employee

-- Q1. employee who earns max salary in each dept.
SELECT *
FROM (
    SELECT
        e.*,
        MAX(salary) OVER (PARTITION BY dept_id) AS max_sal
    FROM employee e
) x
WHERE salary = max_sal;


-- ROW_NUMBER():
select e.*,
row_number() over(partition by dept_id) as row_no
from employee e

-- Q2. fetch 2 employee who joined last in each dept.
SELECT *
FROM (
    SELECT
        e.*,
        ROW_NUMBER() OVER (
            PARTITION BY dept_id
            ORDER BY SUBSTRING(id, 2)::INT DESC -- id is not int so SQL sorts it alphabetically/lexicographically, not numerically.
        ) AS row_no
    FROM employee e
) x
WHERE x.row_no <= 2;


--RANK():
-- Q3. fetch the top 2 employees in each dept earning the max salary.

SELECT *
FROM (SELECT
      e.*,
      RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rnk
FROM employee e) x
WHERE x.rnk<= 2;


-- DENSE_RANK():
SELECT
      e.*,
      RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rnk,
      DENSE_RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS dense_rnk,
      ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rn
FROM employee e


-- LAG(field, prev_position(default = 1), value(default=null)):
-- Q4. fetch a query to display of an employee is higher , lower or equal to the prev wmployee.

SELECT
      e.*,
      LAG(salary) OVER (PARTITION BY dept_id ORDER BY SUBSTRING(id, 2)::INT DESC) AS prev_emp_sal,
      LEAD(salary) OVER (PARTITION BY dept_id ORDER BY SUBSTRING(id, 2)::INT DESC) AS next_emp_sal  
FROM employee e



SELECT
      e.emp_name, e.salary, e.dept_id,
      LAG(salary) OVER (PARTITION BY dept_id ORDER BY SUBSTRING(id, 2)::INT DESC) AS prev_emp_sal,
      CASE WHEN e.salary > LAG(salary) OVER (PARTITION BY dept_id ORDER BY SUBSTRING(id, 2)::INT DESC) THEN 'Higher Salary then Prev emp'
      WHEN e.salary < LAG(salary) OVER (PARTITION BY dept_id ORDER BY SUBSTRING(id, 2)::INT DESC) THEN 'Less Salary then Prev emp'
      WHEN e.salary = LAG(salary) OVER (PARTITION BY dept_id ORDER BY SUBSTRING(id, 2)::INT DESC) THEN 'Equal Salary then Prev emp'
      END as sal_range
FROM employee e






