/*Q4. Departments with more than two employees

Write a query to find departments having more than two employees.

Requirements:
- Display department name.
- Display employee count.
- Only include departments with more than two employees.
Concepts: GROUP BY, HAVING, COUNT().*/

SELECT
    D.dept_name,
    COUNT(E.emp_id) as total_count
FROM departments D
JOIN employees E
ON D.dept_id = E.dept_id
GROUP BY dept_name
HAVING total_count > 2


WITH emp_data AS (
    SELECT
        D.dept_name,
        E.emp_id
    FROM departments D
    JOIN employees E
    ON D.dept_id = E.dept_id
)

SELECT
    dept_name,
    COUNT(emp_id) AS total_count
FROM emp_data
GROUP BY dept_name
HAVING total_count > 2