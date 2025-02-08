-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例4：计算部门内工资排名，成功

-- SQL语句
SELECT depname, empno, salary, rank() OVER (PARTITION BY depname ORDER BY salary) FROM empsalary;

-- 预期结果：执行成功