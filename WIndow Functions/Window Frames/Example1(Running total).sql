SELECT
    emp_name,
    salary,
    
    SUM(salary) OVER(
        ORDER BY emp_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS runnning_sum
FROM employees