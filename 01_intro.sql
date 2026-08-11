create table persons 
(
id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
name text,
email text unique
)

drop table persons

INSERT INTO persons (name, email)
VALUES
    ('Sandip', 'sandip@example.com'),
    ('Rahul', 'rahul@example.com'),
    ('Anita', 'anita@example.com');
    
INSERT INTO persons(id, name, email)
VALUES (100, 'Sandipxx', 'sandipxx@example.com'); --cannot insert into column "id"
    
    
select * from persons


SELECT tablename, indexname FROM pg_indexes WHERE schemaname = 'public';


create table test (
  id int
)

# --  💀 Danger Code  💀  --
-- insert into test (id) values 
--   (1),
--   (2),
--   (3);
-- 
-- select * from test
-- delete from test // with out 'where'
