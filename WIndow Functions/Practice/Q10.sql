/*Q10. Running total

Calculate the running total of employee salaries ordered by employee ID.*/

WITH emp_data AS (
    SELECT
        emp_name,
        salary,
        SUM(salary) OVER(
            ORDER BY salary
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS running_sum
    FROM employees
)

SELECT *
FROM emp_data