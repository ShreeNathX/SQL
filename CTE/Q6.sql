/*
Q6. Department-wise salary statistics

Write a query to calculate salary statistics for each department.

Requirements:
- Display department name.
- Total employees.
- Minimum salary.
- Maximum salary.
- Average salary.
- Include only departments whose average salary is greater than ₹45,000.
Concepts: Multiple aggregate functions, GROUP BY, HAVING
*/

SELECT
    D.dept_name,
    COUNT(E.emp_id) AS total_employees,
    MIN(E.salary) AS min_sal,
    MAX(E.salary) AS max_sal,
    AVG(E.salary) AS avg_sal 
FROM departments D
JOIN employees E
    ON D.dept_id = E.dept_id
GROUP BY D.dept_name
HAVING AVG(E.salary) > 45000
ORDER BY avg_sal DESC


WITH emp_data AS (
    SELECT
        D.dept_name,
        COUNT(E.emp_id) AS total_employees,
        MIN(E.salary) AS min_sal,
        MAX(E.salary) AS max_sal,
        AVG(E.salary) AS avg_sal 
    FROM departments D
    JOIN employees E
        ON D.dept_id = E.dept_id
    GROUP BY dept_name
)
SELECT 
    dept_name,
    total_employees,
    min_sal,
    max_sal,
    avg_sal
FROM emp_data
HAVING avg_sal > 45000
ORDER BY avg_sal DESC