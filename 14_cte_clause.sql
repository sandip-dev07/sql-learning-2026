-- CTE: Common Table Expression | Sub Query Factory
-- using 'WITH' clause

with temp (employee_name, department_id) as (select emp_name, dept_id from employee)
select * from temp

-- 1. fetch employees who earn more than avg salary of all employees.
WITH avg_salary AS (
    SELECT ROUND(AVG(salary), 2) AS salary 
    FROM employee
)
SELECT e.*, avg.salary AS average_salary
FROM employee e, avg_salary avg
WHERE e.salary > avg.salary;


-- 2. find stores who's sales where better than the avg sales across all stores.
-- total sales for each store -> total_sales
-- find the avg sales w.r.t all the stores -> average_sales
-- find the stores where total_sales > average_sales

select * from sales

with cte_total_sales as 
    (select store_name, sum(quantity * price) as total_sales
    from sales group by store_name)
select * from cte_total_sales  
where total_sales > 
    (select round(avg(temp.total_sales), 2) as total_avg_sales
    from cte_total_sales  as temp)
-- total_avg_sales: 2111.25












