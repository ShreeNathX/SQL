CREATE DATABASE XYZ;
USE XYZ;

CREATE TABLE employee(
 id INT PRIMARY KEY,
 name VARCHAR(20),
 salary INT
);

INSERT INTO employee
(id, name, salary)
VALUES
(1, 'Adam', 25000),
(2, 'Bob', 30000),
(3, 'Casey', 40000);

SELECT * FROM employee;

CREATE TABLE Employees (
		emp_id INT PRIMARY KEY,
		name VARCHAR(50),
		department VARCHAR(50),
		salary DECIMAL(10,2)
	);
    

INSERT INTO Employees (emp_id, name, department, salary)
VALUES
(1, 'Rahul', 'IT', 50000),
(2, 'Amit', 'HR', 30000),
(3, 'Priya', 'IT', 60000),
(4, 'Neha', 'HR', 40000),
(5, 'Raj', 'Sales', 25000),
(6, 'Simran', 'IT', 70000);

-- Aggregate Function

SELECT 
	COUNT(*) as total_employees,
    SUM(salary) as total_salary,
    AVG(salary) as average_salary,
    MAX(salary) as maximum_salary,
    MIN(salary) as minimum_salary
FROM Employees

GROUP BY department;
