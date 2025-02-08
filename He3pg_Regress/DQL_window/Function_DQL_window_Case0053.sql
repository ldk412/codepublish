-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例52：第一个值，成功

-- SQL语句
SELECT first_value(unique1) over (ORDER BY four rows between current row and 2 following exclude group),
	unique1, four
FROM tenk1 WHERE unique1 < 10;

-- 预期结果：执行成功