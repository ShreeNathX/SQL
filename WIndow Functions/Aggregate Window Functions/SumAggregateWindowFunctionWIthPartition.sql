-- Calculate total salary separately for each department

SELECT
    emp_name,
    dept_id,
    salary,
    SUM(salary) OVER(
        PARTITION BY dept_id
    ) AS dept_total_salary
FROM employees