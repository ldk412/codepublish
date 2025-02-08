-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例9：空窗口规范，成功

-- SQL语句
SELECT COUNT(*) OVER w FROM tenk1 WHERE unique2 < 10 WINDOW w AS ();

-- 预期结果：执行成功