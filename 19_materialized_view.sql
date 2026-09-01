-- Materialized View: It is a database object, create over SQL query but when u create materialized view it does two things or stores two thing, 1) stores the SQL query 2) stores the data returned from the SQL query.

create table random_tab(id int, val decimal);

insert into random_tab 
select 1, random() from generate_series(1, 10)

SELECT g, random() 
FROM generate_series(1, 100) AS g;

create materialized view random_view as 
select * from random_tab


select * from random_view