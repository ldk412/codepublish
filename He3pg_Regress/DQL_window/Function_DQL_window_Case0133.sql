-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例132：GROUPS测试，成功

-- SQL语句
SELECT sum(unique1) over (partition by ten
	order by four groups between 0 preceding and 0 following exclude current row), unique1, four, ten
FROM tenk1 WHERE unique1 < 10;

-- 预期结果：执行成功