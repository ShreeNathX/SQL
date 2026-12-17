/*Q2. RANK

Display all employees with their salary rank using RANK().*/

WITH emp_data AS (
    SELECT
        emp_name,
        salary,
        RANK() OVER(
            ORDER BY salary DESC
        ) AS sal_rank
    FROM employees
)

SELECT *
FROM emp_data