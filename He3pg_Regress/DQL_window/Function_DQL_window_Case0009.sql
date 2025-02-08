-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例8：空窗口规范，成功

-- SQL语句
SELECT COUNT(*) OVER () FROM tenk1 WHERE unique2 < 10;

-- 预期结果：执行成功