/*Q9. Salary comparison

Display employee name, salary, previous salary, and salary difference using LAG()*/

WITH emp_data AS (
    SELECT
        emp_name,
        salary,
        LAG(salary) OVER(
            ORDER BY salary DESC
        ) AS previous_salary
    FROM employees
)

SELECT
    emp_name,
    salary,
    previous_salary,
    (salary - previous_salary) AS salary_difference
FROM emp_data