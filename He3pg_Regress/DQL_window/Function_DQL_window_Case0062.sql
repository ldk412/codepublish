-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例61：非默认帧规范，成功

-- SQL语句
SELECT sum(unique1) over (w range between unbounded preceding and current row exclude current row),
	unique1, four
FROM tenk1 WHERE unique1 < 10 WINDOW w AS (order by four);

-- 预期结果：执行成功