-- pivot table
create table sales (
  store_id int not null,
  store_name text not null,
  product_name text not null,
  quantity int default 0 check(quantity >= 0),
  price int default 0 check (price >= 0)
)

INSERT INTO sales (store_id, store_name, product_name, quantity, price) VALUES
(104, 'Matrix Store', 'Pendrive', 3, 700),
(101, 'Tech Hub', 'Wireless Mouse', 15, 25),
(101, 'Tech Hub', 'Mechanical Keyboard', 8, 85),
(101, 'Tech Hub', 'USB-C Cable', 30, 12),
(102, 'Gadget Haven', '27-inch Monitor', 4, 320),
(102, 'Gadget Haven', 'Wireless Mouse', 20, 25),
(102, 'Gadget Haven', 'HD Webcam', 12, 60),
(103, 'Pixel Supply', 'Noise-Canceling Headphones', 6, 150),
(103, 'Pixel Supply', 'Laptop Stand', 10, 45),
(103, 'Pixel Supply', 'USB-C Hub', 18, 35),
(101, 'Tech Hub', 'Noise-Canceling Headphones', 3, 150);
  

select * from sales

truncate table sales

-- ------------- Nested Subquery --------------

-- 1. find stores who's sales better than the avg sales accross all stores.
-- total sales for each store
-- find avg sales for all the stores
-- compare 1st & 2nd above res.


-- SELECT 
--     store_id,
--     store_name,
--     SUM(quantity * price) AS total_sales
-- FROM sales
-- GROUP BY store_id, store_name
-- 
-- 
-- select avg(total_sales)
-- from (SELECT 
--     store_id,
--     store_name,
--     SUM(quantity * price) AS total_sales
--     FROM sales
--     GROUP BY store_id, store_name)

-- -------------------------  
  
SELECT 
    *
FROM (
    SELECT 
        store_name,
        SUM(quantity * price) AS total_sales
    FROM sales
    GROUP BY store_name
) AS sales
JOIN (
    SELECT AVG(total_sales) AS av_sales
    FROM (
        SELECT store_name, SUM(quantity * price) AS total_sales
        FROM sales
        GROUP BY store_name
    ) AS sub
) AS avg_sales
on sales.total_sales > avg_sales.av_sales;
    

-- here SUM subquery used twice, so instead of fetching data twice we can use 'WITH' clause.

with sales as (
    SELECT 
        store_name,
        SUM(quantity * price) AS total_sales
    FROM sales
    GROUP BY store_name
)
SELECT * FROM sales
JOIN (SELECT AVG(total_sales) AS av_sales FROM sales) AS avg_sales
on sales.total_sales > avg_sales.av_sales;



-- Different SQL clause where subquery is allowed.
-- SELECT, FROM, WHERE, HAVING

------------- using subquery in SELECT clause.

-- 2. find all the employee details and add remarks to those employees who earn than the avg pay.
select *,
  (
   case when salary > (select avg(salary) from employee)
     then 'Higher Salary than Avg'
     else null
     end
  ) as remarks
 from employee


-- ------------ Having clause ------------

-- 3. find the stores who have sold more units than the avg units sold by all the stores.
select store_name, sum(quantity) from sales group by store_name
having sum(quantity) > (select avg(quantity) from sales);




