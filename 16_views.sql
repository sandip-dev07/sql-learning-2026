-- VIEW: is a database object which is created over a SQL query.
-- VIEW is Virtual Table only stores the structure of a table, but it doesnt store data.
-- Benifits: Security & Abstract Complex Queries

CREATE TABLE customer_data (
    id VARCHAR(3) PRIMARY KEY,
    cust_name TEXT NOT NULL,
    phone BIGINT,
    email TEXT NOT NULL UNIQUE,
    address TEXT
);

CREATE TABLE product_info (
    id VARCHAR(3) PRIMARY KEY,
    prod_name TEXT NOT NULL,
    brand TEXT NOT NULL,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE order_details (
    id VARCHAR(3) PRIMARY KEY,
    prod_id VARCHAR(3) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    cust_id VARCHAR(3) NOT NULL,
    discount NUMERIC(5, 2) NOT NULL DEFAULT 0
        CHECK (discount >= 0 AND discount <= 100),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,

    CONSTRAINT fk_order_product
        FOREIGN KEY (prod_id)
        REFERENCES product_info(id),

    CONSTRAINT fk_order_customer
        FOREIGN KEY (cust_id)
        REFERENCES customer_data(id)
);


-- =========================
-- CUSTOMER DATA
-- =========================

INSERT INTO customer_data (id, cust_name, phone, email, address)
VALUES
('C1', 'Sourav Dey', 9876543210, 'sourav@example.com', 'Agartala'),
('C2', 'Rohan Paul', 9876543211, 'rohan@example.com', 'Kolkata'),
('C3', 'Ankit Sharma', 9876543212, 'ankit@example.com', 'Guwahati'),
('C4', 'Priya Das', 9876543213, 'priya@example.com', 'Delhi'),
('C5', 'Rahul Roy', 9876543214, 'rahul@example.com', 'Bangalore');


-- =========================
-- PRODUCT INFO
-- =========================

INSERT INTO product_info (id, prod_name, brand, price)
VALUES
('P1', 'iPhone 15', 'Apple', 69999.00),
('P2', 'Galaxy S24', 'Samsung', 74999.00),
('P3', 'MacBook Air M3', 'Apple', 114999.00),
('P4', 'ThinkPad E14', 'Lenovo', 68999.00),
('P5', 'AirPods Pro', 'Apple', 24999.00),
('P6', 'Galaxy Buds 2', 'Samsung', 9999.00),
('P7', 'iPad Air', 'Apple', 59999.00),
('P8', 'Redmi Note 13', 'Xiaomi', 18999.00);


-- =========================
-- ORDER DETAILS
-- =========================

INSERT INTO order_details
    (id, prod_id, quantity, cust_id, discount, order_date)
VALUES
('O1', 'P1', 1, 'C1', 5.00, '2026-08-01'),
('O2', 'P2', 2, 'C2', 10.00, '2026-08-02'),
('O3', 'P3', 1, 'C3', 7.50, '2026-08-03'),
('O4', 'P5', 3, 'C1', 0.00, '2026-08-04'),
('O5', 'P4', 1, 'C4', 15.00, '2026-08-05'),
('O6', 'P8', 2, 'C5', 5.00, '2026-08-06'),
('O7', 'P7', 1, 'C2', 12.00, '2026-08-07'),
('O8', 'P6', 2, 'C3', 8.00, '2026-08-08'),
('O9', 'P1', 2, 'C4', 10.00, '2026-08-09'),
('O10', 'P3', 1, 'C5', 20.00, '2026-08-10');
('O11', 'P8', 1, 'C5', 0.00, '2026-08-10');


-------------------------------------------------------------------------------


-- Q1. fetch the order summary (to be given to client/vendor)

CREATE OR REPLACE VIEW order_summary 
AS
(SELECT o.id, o.order_date, p.prod_name, c.cust_name,
       (p.price * o.quantity) -
       ((p.price * o.quantity) * o.discount::float / 100) AS cost
FROM customer_data c
JOIN order_details o ON o.cust_id = c.id
JOIN product_info p ON p.id = o.prod_id);


SELECT * FROM order_summary 

-- RULES: 1. using create or replace in VIEW, cant change column name
--        2. Cant change data type aswell
--        3. Aslo cant change sequence/order of the columns & cant add new column in between but can add end of columns.

-- Let's say, STILL if you wants to change o.id to order_id
alter view order_summary rename column id to order_id
alter view order_summary rename to order_summary_test

-- If I change the structure of the product_info  table then what will happen in VIEW?
-- need to set replace 

create or replace view exp_products
as
(select * from product_info where price > 60000)


select * from exp_products

alter table product_info add column prod_config text


-- Updatable View:
-- RULES:
-- 1. view should be created using only 1 table/view to update
-- 2. update will refelect in original table (single table not for mutliple table)
-- 3. View query cant have DISTINCT, GROUP BY, WITH clause & Window Functions to update



-- WITH CHECK OPTION
create view apple_prods
as
select * from product_info where brand='Apple'

-- lets say accidentally some insert other brand's data in apple_prods view, then????
insert into apple_prods values 
('P9', 'POCO M2 Pro', 'Xiaomi', 13999.00);

-- to avoid this we use WITH CHECK OPTION
create or replace view apple_prods
as
select * from product_info where brand='Apple'
with check option

insert into apple_prods values 
('P11', 'Moto G67', 'Motorola', 11999.00); -- new row violates check option for view "apple_prods"

select * from product_info 





























   