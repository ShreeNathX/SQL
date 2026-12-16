/*
Q3. Department-wise maximum salary

Write a query to find the highest salary in each department.

Requirements:
- Display department name.
- Display maximum salary.
- Sort by maximum salary in descending order.
Concepts: MAX(), GROUP BY.
*/

SELECT
    D.dept_name,
    MAX(E.salary) AS highest_salary
FROM departments D
JOIN employees E
ON D.dept_id = E.dept_id
GROUP BY D.dept_name
ORDER BY highest_salary DESC

WITH emp_data AS (
    SELECT
        D.dept_name,
        E.salary
    FROM departments D
    JOIN employees E
    ON D.dept_id = E.dept_id
)

SELECT
    dept_name,
    MAx(salary) as highest_salary
FROM emp_data
GROUP BY dept_name
ORDER BY highest_salary DESC