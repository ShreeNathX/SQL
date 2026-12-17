/*
Q1. ROW_NUMBER

Display all employees with their salary and a unique row number based on salary in descending order.
*/

WITH emp_data AS (
    SELECT
        emp_name,
        salary,
        ROW_NUMBER() OVER(
            ORDER BY salary DESC
        ) AS row_num
    FROM employees
)

SELECT *
FROM emp_data