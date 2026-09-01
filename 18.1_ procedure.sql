SELECT * FROM pro_sales;
select * from pro_products;


INSERT INTO pro_products (product_code, product_name, price, quantity_remaining, quantity_sold)
VALUES ('P2', 'iPad Air', 650, 1, 9),
        ('P3', 'Macbook Pro', 5000, 2, 48),
        ('P4', 'AirPods Pro', 279, 10, 90);


-- procedure with parameters:


-- For every given PRODUCT and the quantity,
-- 
-- 1. check if product is available based on the required QUANTITY.
-- 2. If available then modify the database tables accordingly.




create or replace procedure pr_buy_products(p_product text, p_quantity int  )
language plpgsql
as $$
declare 
      v_product_code varchar(20);
      v_price float;
      v_cnt int;
begin

      select count(1) 
      into v_cnt
      from pro_products where product_name = p_product
      and quantity_remaining >= p_quantity;
      
      if v_cnt>0 then 
        select product_code, price
        into v_product_code, v_price
        from pro_products where product_name = p_product;
        
        insert into pro_sales (order_date, product_code, quantity_ordered, sale_price)
        values (current_date, v_product_code, p_quantity, (v_price * p_quantity));
        
        update pro_products
        set quantity_remaining  = (quantity_remaining - p_quantity),
            quantity_sold = (quantity_sold + p_quantity)
        where product_code = v_product_code;
        
        raise notice 'Product Sold!';
        
      else
        raise notice 'Insuffecient Quantity!';
      
      end if;
      
end
$$


call pr_buy_products('iPad Air', 1);




