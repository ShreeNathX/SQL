CREATE DATABASE IF NOT EXISTS WINDOW_FUNCTIONS;

USE window_functions;

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    salary INT
);

INSERT INTO Employees (emp_id, emp_name, dept_id, salary)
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


-- Normal
SELECT
    emp_name,
    salary,
    (SELECT AVG(salary) FROM employees) AS company_avg_salary
FROM employees;

FROM employees
GROUP BY emp_name, salary

-- Using OVER()
SELECT 
    emp_name,
    salary,
    AVG(salary) OVER() AS company_avg_salary
FROM employees


-- Using OVER() and PARTITION BY

SELECT
    emp_name,
    dept_id,
    salary,
    AVG(salary) OVER (
        PARTITION BY dept_id
    ) AS dept_avg_salary
FROM employees;

-- IT is giving depatment wise average salary to all the rows


-- ORDER BY, ROW_NUMBER() and OVER()

SELECT
    emp_name,
    salary,
    ROW_NUMBER() OVER(
        ORDER BY salary DESC
    ) AS row_num                -- IT assigns sequential number to each rows
FROM employees


-- RANK()
SELECT
    emp_name,
    salary,
    RANK() OVER(
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees

-- DENSE_RANK()

SELECT
    emp_name,
    salary,
    DENSE_RANK() OVER(
        ORDER BY salary DESC
    ) AS salary_rank1
FROM employees

-- Comparison between ROW_NUMBER(), RANK() and DENSE_RANK()

SELECT
    emp_name,
    salary,
    ROW_NUMBER() OVER(              -- Always unique sequential numbers
        ORDER BY salary DESC
    ) AS row_num,

    RANK() OVER(                    -- Ties share rank; Gaps are created
        ORDER BY salary DESC
    ) AS salary_rank,
    
    DENSE_RANK() OVER(              -- Ties share rank, No gaps
        ORDER BY salary DESC
    ) AS salary_rank1

FROM employees

-- Combination of PARTITION BY AND DENSE_RANK()

SELECT
    emp_name,
    dept_id,
    DENSE_RANK() OVER(
        PARTITION BY dept_id
        ORDER BY salary DESC
    ) AS dept_rank
FROM employees