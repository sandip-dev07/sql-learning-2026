create table family(
  id varchar(3) primary key,
  name text not null,
  age int not null check(age >=0),
  parent_id varchar(3)
)

INSERT INTO family (id, name, age, parent_id)
VALUES
('F1', 'Ramesh', 11, 'F5'), 
('F2', 'Suresh', 28, 'F5'),  
('F3', 'Amit', 20, 'F5'),   
('F4', 'Sunita', 42, NULL),   
('F5', 'Rahul', 63, 'F6'),    
('F6', 'Priya', 75, NULL),    
('F7', 'Karan', 16, 'F4'),    
('F8', 'Neha', 14, 'F4');     


select * from family


-- write a query to fetch the child name and their age corresponding to their parent name and parent age
select c.name as child_name, c.age as child_age, p.name as parent_name, p.age as parent_age
from family c
join family p
on c.parent_id=p.id


