-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例28：第n个值，成功

-- SQL语句
SELECT nth_value(ten, four + 1) OVER (PARTITION BY four), ten, four
	FROM (SELECT * FROM tenk1 WHERE unique2 < 10 ORDER BY four, ten)s;

-- 预期结果：执行成功