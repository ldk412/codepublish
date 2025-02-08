-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例5：使用GROUP BY和窗口函数，成功

-- SQL语句
SELECT four, ten, SUM(SUM(four)) OVER (PARTITION BY four), AVG(ten) FROM tenk1
GROUP BY four, ten ORDER BY four, ten;

-- 预期结果：执行成功