/*Q4. PARTITION BY

Display employee name, department ID, salary, and department-wise average salary.*/

WITH emp_data AS (
    SELECT
        emp_name,
        dept_id,
        salary,
        AVG(salary) OVER(
            PARTITION BY dept_id
        ) AS avg_sal
    FROM employees
)

SELECT *
FROM emp_data