-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例6：使用窗口函数定义，成功

-- SQL语句
SELECT depname, empno, salary, sum(salary) OVER w FROM empsalary WINDOW w AS (PARTITION BY depname);

-- 预期结果：执行成功