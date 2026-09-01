-- A Procedure (or Stored Procedure) in a Relational Database Management System (RDBMS) is a named block of code containing one or more precompiled SQL statements and procedural logic that is stored directly inside the database.
-- 
-- Instead of writing and executing complex queries repeatedly from an application, a stored procedure allows you to save the logic under a specific name and execute it whenever needed using a single command (e.g., EXEC procedure_name).

-- **PROCEDURE can include:**
-- 
-- * SQL Queries
-- * DML, DDL, DCL and TCL commands
-- * Collection types
-- * Cursors
-- * Loop & IF ELSE statements
-- * Variables
-- * Exception Handling
-- * Etc.




-- Basic Syntax:
create or replace procedure pr_name ( p_name varchar, p_age int)
language plpgsql
as $$
declare
    variable
begin 
    procedure body -- all the  logics
end;
$$


-- `$$` (dollar-quoting) is a PostgreSQL syntax used to enclose code blocks without escaping single quotes (`'`).
-- 
-- * **Without `$$`:** Every quote inside code must be escaped as `''`.
-- * **With `$$`:** Allows writing raw SQL, functions, and string queries cleanly without escaping errors.

--------------------------------------------------------------------------------
create table pro_products
(
    product_code VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100),
    price DOUBLE PRECISION,
    quantity_remaining INTEGER,
    quantity_sold INTEGER
);

-- 2. Insert the sample data row
INSERT INTO pro_products (product_code, product_name, price, quantity_remaining, quantity_sold)
VALUES ('P1', 'iPhone 13 Pro Max', 1000, 5, 195);

select * from pro_products


-- 1. Create the table structure
CREATE TABLE pro_sales (
    order_id SERIAL PRIMARY KEY,
    order_date DATE,
    product_code VARCHAR(20),
    quantity_ordered INTEGER,
    sale_price DOUBLE PRECISION
);

-- 2. Insert the sample rows
INSERT INTO pro_sales ( order_date, product_code, quantity_ordered, sale_price)
VALUES 
    ('2022-01-10', 'P1', 100, 120000),
    ('2022-01-20', 'P1', 50, 60000),
    ('2022-02-05', 'P1', 45, 540000);
    
truncate pro_sales 

-- 3. Fetch the data
SELECT * FROM pro_sales;


-- Q1. for every iPhone 12 Pro Max sale , modify the database tables accordingly.

create or replace procedure pr_buy_products()
language plpgsql
as $$
declare 
      v_product_code varchar(20);
      v_price float;
begin
      select product_code, price
      into v_product_code, v_price
      from pro_products where product_name ='iPhone 13 Pro Max';
      
      insert into pro_sales (order_date, product_code, quantity_ordered, sale_price)
      values (current_date, v_product_code, 1, (v_price*1));
      
      update pro_products
      set quantity_remaining  = (quantity_remaining - 1),
          quantity_sold = (quantity_sold + 1)
      where product_code = v_product_code;
      
      
      raise notice 'Product Sold!';
end
$$



call pr_buy_products()


select * from pro_products










