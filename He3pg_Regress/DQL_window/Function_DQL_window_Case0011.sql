-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例10：无窗口操作，失败

-- SQL语句
-- 预期结果：执行失败，无窗口操作
SELECT four FROM tenk1 WHERE FALSE WINDOW w AS (PARTITION BY ten);