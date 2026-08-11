create table company(
  id varchar(3) primary key,
  comp_name text not null unique,
  location text,
  owner text not null
)

insert into company (id, comp_name, location, owner) values
('C1', 'Slugy', 'India', 'Sandip Sarkar')


CREATE TABLE departments (
    id VARCHAR(3) PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE managers (
    id VARCHAR(3) PRIMARY KEY,
    mngr_name TEXT NOT NULL,
    dept_id VARCHAR(3) NOT NULL,

    FOREIGN KEY (dept_id) REFERENCES departments(id)
);

CREATE TABLE employee (
    id VARCHAR(3) PRIMARY KEY,
    emp_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    age INT NOT NULL CHECK (age >= 0),
    salary DECIMAL(10,0) DEFAULT 0 CHECK (salary >= 0),

    dept_id VARCHAR(3) NOT NULL,
    mngr_id VARCHAR(3) NOT NULL,

    FOREIGN KEY (dept_id) REFERENCES departments(id),
    FOREIGN KEY (mngr_id) REFERENCES managers(id)
);

ALTER TABLE employee
ALTER COLUMN mngr_id DROP NOT NULL;

create table projects(
  id varchar(3) PRIMARY KEY,
  proj_name text not null
)

create table employee_projects(
  member_id VARCHAR(3) not null, -- employee or manager
  proj_id VARCHAR (3) not null,
  
  PRIMARY key(member_id, proj_id),
  
  FOREIGN KEY (proj_id) REFERENCES projects(id)
)
  
-----------------------------------------------
-- ==========================
-- Departments
-- ==========================
INSERT INTO departments (id, dept_name)
VALUES
('D5', 'Product Management'),
('D1', 'Engineering'),
('D2', 'Human Resources'),
('D3', 'Finance'),
('D4', 'Marketing'),

update departments set dept_name='Legal' where id='D5'

-- ==========================
-- Managers
-- ==========================
INSERT INTO managers (id, mngr_name, dept_id)
VALUES
('M1', 'Amit Sharma', 'D1'),
('M2', 'Priya Das', 'D2'),
('M3', 'Rahul Sen', 'D3'),
('M4', 'Neha Gupta', 'D4'),
('M5', 'Harshit Mallick', 'D1');

-- ==========================
-- Employees
-- ==========================
INSERT INTO employee
(id, emp_name, email, age, salary, dept_id, mngr_id)
VALUES
('E1', 'Sandip Sarkar', 'sandip@example.com', 24, 65000, 'D1', 'M1'),
('E2', 'Rohan Paul', 'rohan@example.com', 26, 72000, 'D1', 'M1'),
('E3', 'Ananya Roy', 'ananya@example.com', 25, 55000, 'D2', 'M2'),
('E4', 'Sourav Dey', 'sourav@example.com', 29, 90000, 'D1', 'M1'),
('E5', 'Megha Singh', 'megha@example.com', 28, 60000, 'D3', 'M3'),
('E6', 'Arjun Das', 'arjun@example.com', 31, 98000, 'D3', 'M3'),
('E7', 'Pooja Verma', 'pooja@example.com', 27, 58000, 'D4', 'M4'),
('E8', 'Karan Patel', 'karan@example.com', 30, 75000, 'D4', 'M4'),
('E9', 'Hitesh Roy', 'hitesh@example.com', 27, 85000, 'D4', 'M4'),
('E10', 'Zoya Aktar', 'zoya@example.com', 26, 70000, 'D1', '');

-- ==========================
-- Projects
-- ==========================
INSERT INTO projects (id, proj_name)
VALUES
('P1', 'Employee Portal'),
('P2', 'Payroll System'),
('P3', 'HR Management'),
('P4', 'Marketing Dashboard'),
('P5', 'Finance Analytics');

-- ==========================
-- Employee / Manager Projects
-- ==========================
INSERT INTO employee_projects (member_id, proj_id)
VALUES

-- Managers
('M1', 'P1'),
('M1', 'P2'),
('M2', 'P3'),
('M3', 'P5'),
('M4', 'P4'),

-- Employees
('E1', 'P1'),
('E1', 'P2'),
('E2', 'P1'),
('E3', 'P3'),
('E4', 'P1'),
('E4', 'P2'),
('E5', 'P5'),
('E6', 'P5'),
('E7', 'P4'),
('E8', 'P4'),
('E8', 'P1');
-- ---------------------------------------------


SELECT * FROM employee
SELECT * FROM projects
SELECT * FROM departments
SELECT * FROM managers
SELECT * FROM employee_projects

  
  
  
  
  
  