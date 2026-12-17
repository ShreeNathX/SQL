/*Q12. CTE + Window Functions

Find employees whose salary is greater than their department's average salary, and display their department-wise rank.*/

WITH emp_data AS (
    SELECT
        emp_name,
        salary,
        AVG(salary) OVER(
            PARTITION BY dept_id
        ) AS dept_avg,
        RANK() OVER(
            PARTITION BY dept_id
            ORDER BY salary DESC
        ) AS dept_rank
    FROM employees
)
SELECT *
FROM emp_data
WHERE salary > dept_avg