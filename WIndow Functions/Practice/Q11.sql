/*Q11. Multiple window functions

Display employee name, department name, salary, department average salary, and salary rank within the department.*/

WITH emp_data AS (
    SELECT
        emp_name,
        dept_id,
        salary,
        AVG(salary) OVER(
            PARTITION BY dept_id
        ) AS dept_avg,
        RANK() OVER(
            PARTITION BY dept_id
            ORDER BY salary DESC
        ) AS sal_rank
    FROM employees
)

SELECT *
FROM emp_data