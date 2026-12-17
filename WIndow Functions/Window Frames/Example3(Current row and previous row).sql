SELECT
    emp_name,
    salary,
    
    AVG(salary) OVER(
    ORDER BY emp_id
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_avg
FROM employees