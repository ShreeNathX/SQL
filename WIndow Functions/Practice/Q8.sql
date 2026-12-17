/*Q8. Top three employees

Find the top three employees by salary in each department.*/

WITH emp_data AS (
    SELECT
        emp_name,
        salary,
        dept_id,
        ROW_NUMBER() OVER(
            PARTITION BY dept_id
            ORDER BY salary DESC
        ) AS row_num
    FROM employees
)

SELECT *
FROM emp_data
WHERE row_num <= 3;