-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例27：最后一个值（ORDER BY窗口），成功

-- SQL语句
SELECT last_value(ten) OVER (PARTITION BY four), ten, four FROM
	(SELECT * FROM tenk1 WHERE unique2 < 10 ORDER BY four, ten)s
	ORDER BY four, ten;

-- 预期结果：执行成功