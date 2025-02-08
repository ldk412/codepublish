-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例89：RANGE偏移量测试，成功

-- SQL语句
SELECT sum(unique1) over (order by four range between 2::int8 preceding and 1::int2 preceding exclude no others),
	unique1, four
FROM tenk1 WHERE unique1 < 10;

-- 预期结果：执行成功