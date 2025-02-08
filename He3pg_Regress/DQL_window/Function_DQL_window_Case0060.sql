-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例59：非默认帧规范，成功

-- SQL语句
SELECT sum(unique1) over (rows between unbounded preceding and 1 following),
	unique1, four
FROM tenk1 WHERE unique1 < 10;

-- 预期结果：执行成功