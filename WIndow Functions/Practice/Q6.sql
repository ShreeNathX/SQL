/*Q6. Company average

Display all employees whose salary is greater than the company average using AVG() OVER().*/

WITH emp_data AS (
    SELECT
        emp_name,
        salary,
        AVG(salary) OVER() AS company_avg
    FROM employees
)
SELECT *
FROM emp_data
WHERE salary > company_avg