-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例65：非默认帧规范，frame starting offset must not be null

-- SQL语句
SELECT sum(unique1) over
	(order by unique1
	 rows (SELECT unique1 FROM tenk1 ORDER BY unique1 LIMIT 1) + 1 PRECEDING),
	unique1
FROM tenk1 WHERE unique1 < 10;

-- 预期结果：执行失败 frame starting offset must not be null