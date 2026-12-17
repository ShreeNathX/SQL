/*Q3. DENSE_RANK

Display all employees with their salary rank using DENSE_RANK().
*/

WITH emp_data AS (
    SELECT
        emp_name,
        salary,
        DENSE_RANK() OVER(
            ORDER BY salary DESC
        ) AS sal_d_rank
    FROM employees
)
SELECT *
FROM emp_data