-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例7：使用窗口函数排序，成功

-- SQL语句
SELECT depname, empno, salary, rank() OVER w FROM empsalary WINDOW w AS (PARTITION BY depname ORDER BY salary) ORDER BY rank() OVER w;

-- 预期结果：执行成功