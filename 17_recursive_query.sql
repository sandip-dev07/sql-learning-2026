-- Syntax:
WITH RECURSIVE
       ↓
   CTE name
       ↓
   ┌───────────────┐
   │  Base Query   │  → starting point
   │      ↓        │
   │   UNION ALL   │
   │      ↓        │
   │ Recursive     │  → refers back to CTE
   │ Query         │
   │      ↓        │
   │ WHERE ...     │  → termination condition
   └───────────────┘
       ↓
SELECT FROM CTE



WITH RECURSIVE cte_name AS (

    -- Anchor / Base Query
    SELECT ...

    UNION ALL

    -- Recursive Query
    SELECT ...
    FROM cte_name
    WHERE <termination_condition>

)

SELECT *
FROM cte_name;





-- Q1. display no from 1 to 10 without using any built in functions.
with recursive numbers as
  (
    select 1 as n -- This creates the first row: numbers = {1}
    
    union
    
    select n + 1 
    from numbers where n < 10
  )
select * from numbers


WITH numbers AS (
    SELECT 1 AS n
)
SELECT * FROM numbers;


-- Q1. find the hierarchy of employees under a given manager.
create table employee_details(
  id serial primary key,
  name text not null,
  manager_id int,
  salary int default 0,
  designation text
)

INSERT INTO employee_details (id, name, manager_id, salary, designation)
VALUES
(1, 'Shripadh', NULL, 10000, 'CEO'),
(2, 'Satya', 5, 1400, 'Software Engineer'),
(3, 'Jia', 5, 500, 'Data Analyst'),
(4, 'David', 5, 1800, 'Data Scientist'),
(5, 'Michael', 7, 3000, 'Manager'),
(6, 'Arvind', 7, 2400, 'Architect'),
(7, 'Asha', 1, 4200, 'CTO'),
(8, 'Maryam', 1, 3500, 'Manager'),
(9, 'Reshma', 8, 2000, 'Business Analyst'),
(10, 'Akshay', 8, 2500, 'Java Developer');


with recursive emp_hierarchy as
  (
    select id, name, manager_id, designation, 1 as Level from employee_details where name='Asha'
    
    union all
    
    select E.id, E.name, E.manager_id, E.designation, H.level+1 as level
    from emp_hierarchy H
    join employee_details E on H.id = E.manager_id
  )
select * from emp_hierarchy




-- Q3. find the hierarchy of manager under a given employee.
with recursive emp_hierarchy as
  (
    select id, name, manager_id, designation, 1 as Level from employee_details where name='David'
    
    union all
    
    select E.id, E.name, E.manager_id, E.designation, H.level+1 as level
    from emp_hierarchy H
    join employee_details E on E.id = H.manager_id
  )
select EH.id as emp_id, EH.name as emp_name, ED.name as manager_name from emp_hierarchy EH
join employee_details ED on ED.id=EH.manager_id





















 

