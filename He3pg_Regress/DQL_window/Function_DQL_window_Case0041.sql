-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例40：非默认帧规范，成功

-- SQL语句
SELECT four, ten,
	sum(ten) over (partition by four order by ten range between unbounded preceding and current row),
	last_value(ten) over (partition by four order by ten range between unbounded preceding and current row)
FROM (select distinct ten, four from tenk1) ss;

-- 预期结果：执行成功