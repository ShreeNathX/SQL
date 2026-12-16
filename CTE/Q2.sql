/*Q2. Employees earning above ₹40,000

Write a query to find employees whose salary is greater than ₹40,000.

Requirements:
- Display employee ID, name, salary, and department name.
- Sort salary in descending order.
Concepts: INNER JOIN, WHERE, ORDER BY.*/

SELECT
    E.emp_id,
    E.emp_name,
    E.salary,
    D.dept_name
FROM employees E
JOIN departments D
ON E.dept_id = D.dept_id
WHERE E.salary > 40000
ORDER BY salary DESC


WITH employee_data AS (
    SELECT 
        E.emp_id,
        E.emp_name,
        E.salary,
        D.dept_name
    FROM employees E
    JOIN departments D
    ON E.dept_id = D.dept_id
    WHERE salary > 40000
)

SELECT *
FROM employee_data
ORDER BY salary DESC