-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例3：计算部门工资总和，成功

-- SQL语句
SELECT depname, empno, salary, sum(salary) OVER (PARTITION BY depname) FROM empsalary ORDER BY depname, salary;

-- 预期结果：执行成功