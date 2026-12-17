SELECT
    emp_name,
    salary,

    SUM(salary) OVER(
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS running_total
FROM employees