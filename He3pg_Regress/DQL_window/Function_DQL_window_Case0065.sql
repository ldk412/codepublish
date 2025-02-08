-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例64：第一个值，成功

-- SQL语句
SELECT first_value(unique1) over w,
	nth_value(unique1, 2) over w AS nth_2,
	last_value(unique1) over w, unique1, four
FROM tenk1 WHERE unique1 < 10
WINDOW w AS (order by four range between current row and unbounded following);

-- 预期结果：执行成功