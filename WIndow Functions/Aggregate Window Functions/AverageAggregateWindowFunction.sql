-- Calculate department-wise average salary

SELECT
    emp_name,
    dept_id,
    salary,
    AVG(salary) OVER(
        PARTITION BY dept_id
    ) AS dept_avg_salary
FROM employees