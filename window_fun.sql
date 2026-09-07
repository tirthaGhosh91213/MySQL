use mysqltirtha;
-- Window function

-- CREATE TABLE Employee (
--     id INT PRIMARY KEY,
--     name VARCHAR(50),
--     department VARCHAR(50),
--     salary INT
-- );
-- INSERT INTO Employee (id, name, department, salary)
-- VALUES
-- (1, 'Rahul', 'IT', 30000),
-- (2, 'Amit', 'IT', 40000),
-- (3, 'Riya', 'IT', 50000),
-- (4, 'Sourav', 'HR', 25000),
-- (5, 'Priya', 'HR', 35000),
-- (6, 'Ankit', 'HR', 45000);

-- SELECT
--     *,SUM(salary) OVER(
--         PARTITION BY department
--         ORDER BY id
--         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
--     ) AS running_salary
-- FROM Employee;

-- SELECT
--     *,SUM(salary) OVER(
--         PARTITION BY department
--         ORDER BY id
--         ROWS BETWEEN UNBOUNDED PRECEDING AND unbounded following
--     ) AS department_Total_sal
-- FROM Employee;

-- select *,dense_rank() over (
-- partition by department order by salary desc ) as 'rank' from Employee;
select *,
LAG(salary) OVER(
    PARTITION BY department
    ORDER BY id
) as previous_salary from Employee
ORDER BY department DESC;

