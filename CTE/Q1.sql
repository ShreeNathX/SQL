/*Q1. Department-wise employee count

Write a query to find the total number of employees in each department.

Requirements:
- Display department name.
- Display total employees.
- Sort by employee count in descending order.
Concepts: INNER JOIN, GROUP BY, COUNT().*/

SELECT
    D.dept_name,
    COUNT(E.emp_id) as total_employee
FROM departments D
JOIN employees E
ON D.dept_id = E.dept_id
GROUP BY dept_name
ORDER BY total_employee DESC;



-- With CTE

WITH employee_data AS(
    SELECT
        D.dept_name,
        E.emp_id
    FROM departments D
    JOIN employees E
    ON D.dept_id = E.dept_id
)

SELECT
    dept_name,
    COUNT(emp_id) AS total_employee
FROM employee_data
GROUP BY dept_name
ORDER BY total_employee DESC


