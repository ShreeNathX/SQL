-- Get minimum and maximum salary for each department alongside employee

SELECT
    emp_name,
    dept_id,
    salary,
    
    MIN(salary) OVER(
        PARTITION BY dept_id
    ) AS min_sal,

    MAX(salary) OVER(
        PARTITION BY dept_id
    ) AS max_sal
FROM employees