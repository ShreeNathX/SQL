/*
Q5. Employees earning above the company average

Write a query to find employees whose salary is greater than the overall average salary.

Requirements:
- Display employee name and salary.
- Display the company average salary alongside each employee.
- Sort by salary descending.
Concepts: Subquery, AVG(), CTE.*/

SELECT
    E.emp_name,
    E.salary,
    (SELECT AVG(salary) FROM employees) AS avg_sal
FROM employees E
GROUP BY emp_name, salary
HAVING E.salary >
    (SELECT 
        AVG(salary) AS avg_salary
        FROM employees
    )
ORDER BY salary DESC


WITH avg_salary AS (
    SELECT
        AVG(salary) as avg_sal
    FROM employees
),

emp_data AS (
    SELECT 
        E.emp_name,
        E.salary
    FROM employees E
    JOIN departments D
    ON E.dept_id = D.dept_id
)

SELECT 
    e.emp_name,
    e.salary,
    s.avg_sal
FROM emp_data e
CROSS JOIN avg_salary s
WHERE e.salary > s.avg_sal
ORDER BY e.salary DESC

