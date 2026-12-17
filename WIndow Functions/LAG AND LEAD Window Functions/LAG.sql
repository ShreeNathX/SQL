-- Compare an employees salary with the previous employee's salary in salary order

SELECT
    emp_name,
    salary,

    LAG(salary) OVER(
        ORDER BY salary DESC
    ) AS pervious_salary
FROM employees