create table employees 
(
    id int generated always as identity primary key,
    f_name text not null,
    l_name text,
    email text not null unique,
    age int not null check (age >= 18),
    dept text,
    salary decimal(10, 2) default 0 check (salary >= 0)
)  

-- update column: set default & add CONSTRAINT
ALTER TABLE employees
ALTER COLUMN salary SET DEFAULT 0;

ALTER TABLE employees
ADD CONSTRAINT chk_salary
CHECK (salary >= 0);  


INSERT INTO employees (f_name, l_name, email, age, dept, salary)
VALUES
('Sandip', 'Sarkar', 'sandip@example.com', 24, 'IT', 65000.00),
('Rahul', 'Sharma', 'rahul@example.com', 28, 'HR', 45000.50),
('Priya', 'Verma', 'priya@example.com', 26, 'Finance', 72000.75),
('Amit', 'Das', 'amit@example.com', 31, 'IT', 85000.00),
('Sneha', 'Roy', 'sneha@example.com', 29, 'Marketing', 58000.00),
('Arjun', 'Patel', 'arjun@example.com', 35, 'Sales', 67000.25),
('Neha', 'Singh', 'neha@example.com', 23, 'HR', 42000.00),
('Rohit', 'Kumar', 'rohit@example.com', 30, 'IT', 95000.00),
('Ananya', 'Ghosh', 'ananya@example.com', 27, 'Finance', 76000.50),
('Vikram', 'Mehta', 'vikram@example.com', 40, 'Management', 120000.00),
('Karan', 'Malhotra', 'karan@example.com', 32, 'IT', 88000.00),
('Pooja', 'Nair', 'pooja@example.com', 25, 'HR', 47000.00),
('Rakesh', 'Yadav', 'rakesh@example.com', 38, 'Sales', 91000.50),
('Meera', 'Joshi', 'meera@example.com', 27, 'Marketing', 61000.00),
('Sourav', 'Chatterjee', 'sourav@example.com', 29, 'Finance', 79000.75),
('Nikita', 'Kapoor', 'nikita@example.com', 24, 'IT', 56000.00),
('Aditya', 'Mishra', 'aditya@example.com', 33, 'Operations', 73000.25),
('Ishita', 'Sen', 'ishita@example.com', 26, 'Finance', 68000.00),
('Manish', 'Gupta', 'manish@example.com', 41, 'Management', 135000.00),
('Riya', 'Banerjee', 'riya@example.com', 22, 'HR', 40000.00);

# add new column
ALTER TABLE employees
ADD COLUMN join_date DATE;

-- fetch all employees data
select * from employees 

-- Update the new column:
-- For a single employee:
update employees set join_date = '2026-01-10' where id=1


-- ALTER: changes the table structure (schema: columns, rules). (Remove a column, Add a column, Rename a column, Change data type, Add a constraint)
-- UPDATE: changes the data (rows).

-- Table schema: create, alter, delete, drop
-- Table data: update, insert, delete

-- SET = Update an existing property


-- check indexed fields:
select * from pg_indexes where tablename='employees'
 