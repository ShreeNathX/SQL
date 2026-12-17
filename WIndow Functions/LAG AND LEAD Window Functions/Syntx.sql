SELECT 
    emp_name,
    salary,

    LAG(salary, 2, 100) OVER(
        ORDER BY salary DESC
    ),

    LEAD(salary, 2, 200) OVER(
        ORDER BY salary DESC
    )
FROM employees