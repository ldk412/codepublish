-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例128：GROUPS测试，成功

-- SQL语句
SELECT sum(unique1) over (order by four groups between 2 preceding and 1 following
	exclude current row), unique1, four
FROM tenk1 WHERE unique1 < 10;

-- 预期结果：执行成功