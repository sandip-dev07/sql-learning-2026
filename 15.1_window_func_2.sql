select  * from products

-- Q1. write query to display the most expensive product under each category (corresponding to each record).
SELECT *
FROM (SELECT
      p.*,
      RANK() OVER (PARTITION BY prod_category ORDER BY price DESC) AS rnk
FROM products p) x
WHERE x.rnk<= 1;

-- alternative way: -- FIRST VALUE:
SELECT *, 
      FIRST_VALUE(product_name) OVER (PARTITION BY prod_category ORDER BY price DESC) AS exp_product
FROM products


-- Q2. write query to display the least expensive product under each category (corresponding to each record).
SELECT *, 
      LAST_VALUE(product_name) 
      OVER (PARTITION BY prod_category ORDER BY price DESC) 
      AS exp_product
FROM products
-- it will not work, because of default frame clause.



--- FRAME CLAUSE: is a subset of partition created by window function.
-- default frame clause:  OVER (PARTITION BY prod_category ORDER BY price DESC range between unbounded preceding and current row) 
SELECT *, 
      FIRST_VALUE(product_name) OVER (PARTITION BY prod_category ORDER BY price DESC) AS exp_product,
      LAST_VALUE(product_name) OVER (PARTITION BY prod_category ORDER BY price DESC range between unbounded preceding and unbounded following) AS least_product -- fix frame clause
FROM products

-- clean way: (using WINDOW)
SELECT *, 
      FIRST_VALUE(product_name) OVER w AS exp_product,
      LAST_VALUE(product_name) OVER w AS least_product -- fix frame clause
FROM products
WINDOW w AS (PARTITION BY prod_category ORDER BY price DESC range between unbounded preceding and unbounded following)





-- NTH_VALUE: 
-- Q3. write query to display the 2nd most expensive product under each category.
SELECT *, 
      FIRST_VALUE(product_name) OVER w AS exp_product,
      LAST_VALUE(product_name) OVER w AS least_product, -- fix frame clause
      NTH_VALUE(product_name, 2) OVER w AS sec_exp_product
FROM products
WINDOW w AS (PARTITION BY prod_category ORDER BY price DESC range between unbounded preceding and unbounded following)



-- NTILE: 
-- Q4. write query to segregate all the expensive, mid range and cheaper phones.
select *,
ntile(3) over(order by price desc) as buckets
from products
where prod_category='Phone';


select product_name, price, prod_category,
  case when x.buckets = 1 then 'Expensive Phone'
       when x.buckets = 2 then 'Mid Range Phone'
       when x.buckets = 3 then 'Cheap Phone'
  end
from
(select *,
  ntile(3) over(order by price desc) as buckets
from products where prod_category='Phone') x






-- PERCENT_RANK: (relative rank of the current row / Percentage Ranking)
-- VALUE -> 1 <= PERCENT_RANK > 0;
-- FORMULA: current row no -1 / total no of rows - 1

-- Q5. Query to identify how much percentage more expensive is "iPhone 12 Pro Max" when compared to all Phones.

select *,
  percent_rank() over(order by price) as per_rank,
  round(percent_rank() over(order by price)::numeric * 100, 2) as percentage_rank
from products where prod_category = 'Phone'




select product_name, percentage_rank
from 
    (select *,
      percent_rank() over(order by price) as per_rank,
      round(percent_rank() over(order by price)::numeric * 100, 2) as percentage_rank
    from products where prod_category = 'Phone') x
where x.product_name='iPhone 12 Pro Max'







