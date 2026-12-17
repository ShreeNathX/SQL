-- Calculate total salary of the entire company alongside of each employee

SELECT
    emp_id,
    salary,
    SUM(salary) OVER() AS company_total_salary
FROM employees