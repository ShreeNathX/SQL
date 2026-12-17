/*Q5. Department-wise ranking

Rank employees by salary within their respective departments using DENSE_RANK().*/

WITH emp_data AS (
    SELECT
        emp_name,
        dept_id,
        salary,
        DENSE_RANK() OVER(
            PARTITION BY dept_id
            ORDER BY salary DESC
        ) AS dept_rank
    FROM employees
)

SELECT *
FROM emp_data