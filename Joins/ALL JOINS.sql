/*Learning Joins in SQL*/

CREATE DATABASE IF NOT EXISTS Join_Practice;
USE join_practice;

/*
1. Employees – Employee information.
2. Departments – Department information.
3. Projects – Project information.
*/

-- Table 1: Employees
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department_id INT,
    salary INT
);

-- Insert 10 records:
INSERT INTO Employees VALUES
(1, 'Rahul', 101, 50000),
(2, 'Amit', 102, 40000),
(3, 'Priya', 103, 60000),
(4, 'Neha', 104, 45000),
(5, 'Raj', 105, 35000),
(6, 'Simran', 101, 70000),
(7, 'Karan', 102, 55000),
(8, 'Anjali', 106, 48000),
(9, 'Vikas', NULL, 30000),
(10, 'Pooja', 110, 65000);

-- Table 2: Departments
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);

-- Insert 10 records:
INSERT INTO Departments VALUES
(101, 'IT', 'Delhi'),
(102, 'HR', 'Mumbai'),
(103, 'Finance', 'Pune'),
(104, 'Marketing', 'Indore'),
(105, 'Sales', 'Bhopal'),
(107, 'Research', 'Jaipur'),
(108, 'Design', 'Chennai'),
(109, 'Security', 'Noida'),
(111, 'Testing', 'Kolkata'),
(112, 'Support', 'Hyderabad');

-- Table 3: Projects
CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50),
    emp_id INT,
    budget INT
);

-- Insert 10 records:
INSERT INTO Projects VALUES
(201, 'AI System', 1, 500000),
(202, 'Web Portal', 2, 300000),
(203, 'Data Analysis', 3, 400000),
(204, 'Mobile App', 4, 250000),
(205, 'Cloud Migration', 6, 600000),
(206, 'Cyber Security', 7, 450000),
(207, 'ERP System', 11, 350000),
(208, 'Chatbot', 12, 200000),
(209, 'Automation', 13, 300000),
(210, 'Testing Tool', 14, 150000);

-- View All Tables
SELECT * FROM Employees;

SELECT * FROM Departments;

SELECT * FROM Projects;


/* INNER JOIN
Returns only matching records from both tables. */
SELECT 
	E.emp_id,
    E.emp_name,
    D.department_name
FROM employees E
INNER JOIN departments D
ON E.department_id = D.department_id;

/*
Output:
1	Rahul	IT
2	Amit	HR
3	Priya	Finance
4	Neha	Marketing
5	Raj	Sales
6	Simran	IT
7	Karan	HR
*/

 /*LEFT JOIN (LEFT OUTER JOIN)
Returns all employees and matching department details. Unmatched department details become NULL.*/

SELECT 
	E.emp_id,
    E.emp_name,
    E.department_id,
    D.department_name
FROM employees E
LEFT JOIN departments D
ON E.department_id = D.department_id;

/*
Output: 
1	Rahul	101	IT
2	Amit	102	HR
3	Priya	103	Finance
4	Neha	104	Marketing
5	Raj	105	Sales
6	Simran	101	IT
7	Karan	102	HR
8	Anjali	106	NULL
9	Vikas	NULL NULL	
10	Pooja	110	NULL*/

/* RIGHT JOIN (RIGHT OUTER JOIN)
Returns all departments and matching employee details.*/
SELECT
    E.emp_id,
    E.emp_name,
    D.department_id,
    D.department_name
FROM Employees E
RIGHT JOIN Departments D
ON E.department_id = D.department_id;

/*
Ouput:
6	Simran	101	IT
1	Rahul	101	IT
7	Karan	102	HR
2	Amit	102	HR
3	Priya	103	Finance
4	Neha	104	Marketing
5	Raj	105	Sales
		107	Research
		108	Design
		109	Security
		111	Testing
		112	Support*/
        
/*FULL OUTER JOIN
Returns all matching and unmatched records from both tables.

MySQL does not directly support FULL OUTER JOIN, so use UNION.*/

SELECT
    E.emp_id,
    E.emp_name,
    D.department_id,
    D.department_name
FROM Employees E
LEFT JOIN Departments D
ON E.department_id = D.department_id

UNION

SELECT
    E.emp_id,
    E.emp_name,
    D.department_id,
    D.department_name
FROM Employees E
RIGHT JOIN Departments D
ON E.department_id = D.department_id;


/*CROSS JOIN
Returns every possible combination of records from both tables.*/

SELECT
    E.emp_name,
    D.department_name
FROM Employees E
CROSS JOIN Departments D;

/*SELF JOIN
Joins a table with itself.

Here, we compare employees' salaries to find employees who earn more than other employees.*/

SELECT
    E1.emp_name AS employee,
    E1.salary AS employee_salary,
    E2.emp_name AS compared_employee,
    E2.salary AS compared_salary
FROM Employees E1
INNER JOIN Employees E2
ON E1.salary > E2.salary;

-- This returns employee pairs where the first employee earns more than the second.

/*NATURAL JOIN
Automatically joins tables using all common column names.

Employees and Departments share department_id.*/
SELECT *
FROM Employees
NATURAL JOIN Departments;


/*EQUI JOIN
Uses the equality operator (=) to match records.*/
SELECT
    E.emp_name,
    D.department_name
FROM Employees E
INNER JOIN Departments D
ON E.department_id = D.department_id;

/*NON-EQUI JOIN
Uses comparison operators such as >, <, >=, <= or BETWEEN.

Example: Find projects whose budget is greater than the employee's salary.*/

SELECT
    E.emp_name,
    E.salary,
    P.project_name,
    P.budget
FROM Employees E
INNER JOIN Projects P
ON E.salary < P.budget;


/*LEFT SEMI JOIN
Returns employees having at least one matching department.

SQL implementation: EXISTS.*/

SELECT
    E.emp_id,
    E.emp_name,
    E.department_id
FROM Employees E
WHERE EXISTS (
    SELECT 1
    FROM Departments D
    WHERE E.department_id = D.department_id
);

-- Remember: Only columns from the left table are returned. Multiple matches in the right table do not multiply the employee rows.

/* LEFT ANTI JOIN
Returns employees who do not have a matching department.

SQL implementation: NOT EXISTS.*/
SELECT
    E.emp_id,
    E.emp_name,
    E.department_id
FROM Employees E
WHERE NOT EXISTS (
    SELECT 1
    FROM Departments D
    WHERE E.department_id = D.department_id
);

/*JOIN with Three Tables
You can join more than two tables in one SQL query.

Example: Display employee name, department name and project name.*/

SELECT
    E.emp_id,
    E.emp_name,
    D.department_name,
    P.project_name,
    P.budget
FROM Employees E
INNER JOIN Departments D
    ON E.department_id = D.department_id
INNER JOIN Projects P
    ON E.emp_id = P.emp_id;
    
    