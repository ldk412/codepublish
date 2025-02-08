-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例96：RANGE偏移量测试，成功

-- SQL语句
SELECT sum(unique1) over (partition by four order by unique1 range between 5::int8 preceding and 6::int2 following
	exclude current row),unique1, four
FROM tenk1 WHERE unique1 < 10;

-- 预期结果：执行成功