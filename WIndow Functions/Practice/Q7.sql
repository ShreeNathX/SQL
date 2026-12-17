/*Q7. Second-highest salary

Find employees earning the second-highest distinct salary in each department.*/

WITH emp_data AS (
    SELECT
        emp_name,
        salary,
        dept_id,
        DENSE_RANK() OVER(
            PARTITION BY dept_id
            ORDER BY salary DESC
        ) AS d_rank_num
    FROM employees
)

SELECT *
FROM emp_data
WHERE d_rank_num = 2