-- Count employees in each department

SELECT
    emp_name,
    dept_id,
    COUNT(*) OVER(
        PARTITION BY dept_id
    ) AS total_employees
FROM employees