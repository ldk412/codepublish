-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例17：分位数，成功

-- SQL语句
SELECT ntile(3) OVER (ORDER BY ten, four), ten, four FROM tenk1 WHERE unique2 < 10;

-- 预期结果：执行成功