CREATE DATABASE IF NOT EXISTS CTE_PRACTICE;

USE CTE_PRACTICE;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    salary INT
);

INSERT INTO employees 
(emp_id, emp_name, dept_id, salary)
VALUES
(1, 'Rahul', 101, 50000),
(2, 'Amit', 102, 30000),
(3, 'Priya', 101, 30000),
(4, 'Neha', 103, 60000),
(5, 'Raj', 102, 40000),
(6, 'Simaran', 101, 55000),
(7, 'Karan', 103, 65000),
(8, 'Anjali', 104, 45000),
(9, 'Vikas', 104, 60000),
(10, 'Pooja', 102, 75000);


CREATE TABLE departments(
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

INSERT INTO departments
(dept_id, dept_name)
VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance'),
(104, 'Sales');



-- Without CTE

SELECT
    D.dept_name,
    COUNT(E.emp_id) AS total_employees,
    AVG(E.salary) AS avg_salary,
    SUM(E.salary) AS total_salary
FROM employees E

INNER JOIN departments D
ON E.dept_id = D.dept_id

WHERE E.salary > 30000
GROUP BY D.dept_name

HAVING COUNT(emp_id) >= 2
AND AVG(E.salary) > 45000

ORDER BY avg_salary DESC;


-- WITH CTE

WITH employee_data AS (
    SELECT
        E.emp_id,
        E.emp_name,
        E.salary,
        D.dept_name

    FROM employees E

    INNER JOIN departments D
    ON E.dept_id = D.dept_id

    WHERE E.salary > 30000
)

SELECT
    dept_name,
    COUNT(emp_id) AS total_employees,
    AVG(salary) AS avg_salary,
    SUM(salary) AS total_salary

FROM employee_data
GROUP BY dept_name
HAVING COUNT(emp_id) >= 2
AND AVG(salary) > 45000

ORDER BY avg_salary;