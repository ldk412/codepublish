-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例34：混合聚合和窗口函数，成功

-- SQL语句
SELECT sum(salary) OVER w, rank() OVER w FROM empsalary WINDOW w AS (PARTITION BY depname ORDER BY salary DESC);

-- 预期结果：执行成功