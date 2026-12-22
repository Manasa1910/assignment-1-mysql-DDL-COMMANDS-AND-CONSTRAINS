
USE employee;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);
CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100)
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2) DEFAULT 0,
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2) DEFAULT 0,
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);
INSERT INTO Departments (department_id, department_name)
VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'IT'),
(4, 'Marketing');
INSERT INTO Location (location_id, city, state)
VALUES
(1, 'Kannur', 'Kerala'),
(2, 'Kochi', 'Kerala'),
(3, 'Coimbatore', 'Tamil Nadu'),
(4, 'Bangalore', 'Karnataka');
INSERT INTO Employees
(employee_name, email, salary, department_id, location_id)
VALUES
('Anu', 'anu@gmail.com', 25000, 1, 1),
('Rahul', 'rahul@gmail.com', 30000, 2, 2),
('Neha', 'neha@gmail.com', 35000, 3, 3),
('Arun', 'arun@gmail.com', 28000, 4, 4);
SELECT * FROM Employees;
SELECT * FROM Departments;
SELECT * FROM Location;
UPDATE Employees
SET salary = 40000
WHERE employee_id = 1;
DELETE FROM Employees
WHERE employee_id = 4;
ALTER TABLE Employees
ADD phone_number VARCHAR(15);
ALTER TABLE Employees
ADD gender ENUM('M','F'),
ADD age INT,
ADD hire_date DATE,
ADD designation VARCHAR(100);	
ALTER TABLE Departments
MODIFY department_name VARCHAR(100) NOT NULL UNIQUE;
ALTER TABLE Location
MODIFY location_id INT AUTO_INCREMENT,
MODIFY city VARCHAR(100) NOT NULL,
ADD UNIQUE (city);
ALTER TABLE Location
MODIFY city VARCHAR(100) NOT NULL,
ADD UNIQUE (city);
ALTER TABLE Employees
ADD CONSTRAINT chk_employee_age CHECK (age >= 18);
ALTER TABLE Employees
ALTER COLUMN hire_date SET DEFAULT (CURRENT_DATE);
ALTER TABLE Employees
MODIFY designation VARCHAR(200);
ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
TRUNCATE TABLE Employees;
DROP TABLE Employees;
DROP DATABASE employee;
CREATE DATABASE employee;
USE employee;
CREATE DATABASE employee;
USE employee;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Locations (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    city VARCHAR(100) NOT NULL UNIQUE,
    state VARCHAR(100)
);
CREATE TABLE Employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2),
    gender ENUM('M','F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(200),
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Locations(location_id)
);
INSERT INTO Departments (department_id, department_name)
VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'IT'),
(4, 'Marketing');
INSERT INTO Locations (city, state)
VALUES
('Kannur', 'Kerala'),
('Kochi', 'Kerala'),
('Coimbatore', 'Tamil Nadu'),
('Bangalore', 'Karnataka');
INSERT INTO Employees
(employee_name, email, salary, gender, age, designation, department_id, location_id)
VALUES
('Anu', 'anu@gmail.com', 25000, 'F', 25, 'HR Executive', 1, 1),
('Rahul', 'rahul@gmail.com', 30000, 'M', 28, 'Accountant', 2, 2),
('Neha', 'neha@gmail.com', 35000, 'F', 30, 'Developer', 3, 3),
('Arun', 'arun@gmail.com', 28000, 'M', 26, 'Analyst', 4, 4);
SELECT * FROM Employees;
SELECT * FROM Departments;
SELECT * FROM Locations;
UPDATE Employees
SET salary = 40000
WHERE employee_id = 1;
DELETE FROM Employees
WHERE employee_id = 4;
ALTER TABLE Employees
ADD phone_number VARCHAR(15);
ALTER TABLE Employees
ADD gender_test VARCHAR(10),
ADD age_test INT,
ADD hire_date DATE;
ALTER TABLE Employees
ADD gender_test VARCHAR(10),
ADD age_test INT;
ALTER TABLE Departments
MODIFY department_name VARCHAR(100) NOT NULL UNIQUE;
ALTER TABLE Locations
MODIFY city VARCHAR(100) NOT NULL;
ALTER TABLE Employees
ADD CONSTRAINT chk_employee_age CHECK (age >= 18);
ALTER TABLE Employees
ALTER COLUMN hire_date SET DEFAULT (CURRENT_DATE);
ALTER TABLE Employees
MODIFY designation VARCHAR(200);
ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Locations TO Location_Info;
TRUNCATE TABLE Employees;
DROP TABLE Employees;
RENAME TABLE Location_Info TO Locations;
SHOW DATABASES;
SHOW DATABASES;
USE employee;
SHOW TABLES;
SELECT * FROM Employees;
SELECT * FROM Departments;
SELECT * FROM Location;
SELECT * FROM Departments_Info;
SELECT * FROM Locations;
DESCRIBE Locations;
DESCRIBE Departments_Info;
DESCRIBE Employees;
CREATE DATABASE employee_assignment;
USE employee_assignment;
CREATE DATABASE IF NOT EXISTS employee_assignment;
USE employee_assignment;
CREATE DATABASE employee_assignment;
USE employee_assignment;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(30) NOT NULL UNIQUE
);
CREATE TABLE Employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M','F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(200),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    email VARCHAR(100) UNIQUE,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);
INSERT INTO Departments (department_id, department_name)
VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'IT'),
(4, 'Marketing');
INSERT INTO Location (location)
VALUES
('Kannur'),
('Kochi'),
('Coimbatore'),
('Bangalore');
INSERT INTO Employees
(employee_name, gender, age, designation, department_id, location_id, salary, email)
VALUES
('Anu', 'F', 25, 'HR Executive', 1, 1, 25000, 'anu@gmail.com'),
('Rahul', 'M', 28, 'Accountant', 2, 2, 30000, 'rahul@gmail.com'),
('Neha', 'F', 30, 'Developer', 3, 3, 35000, 'neha@gmail.com'),
('Arun', 'M', 26, 'Analyst', 4, 4, 28000, 'arun@gmail.com');
SELECT * FROM Departments;
SELECT * FROM Location;
SELECT * FROM Employees;
ALTER TABLE Employees ADD COLUMN phone_number VARCHAR(15);
CREATE DATABASE employee_ddl;
USE employee_ddl;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);
CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location VARCHAR(30)
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(50),
    gender ENUM('M','F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);
ALTER TABLE Employees
ADD COLUMN email VARCHAR(100);
ALTER TABLE Employees
MODIFY COLUMN designation VARCHAR(200);
ALTER TABLE Employees
MODIFY COLUMN designation VARCHAR(200);
ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
TRUNCATE TABLE Employees;
DROP TABLE Employees;
DROP DATABASE employee_ddl;
USE employee_assignment;
SHOW TABLES;
USE employee_assignment;
SHOW TABLES;
USE employee_assignment;
SHOW TABLES;
SELECT * FROM Departments;
SELECT * FROM Location;
SELECT * FROM Employees;