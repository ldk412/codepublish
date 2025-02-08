-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例110：第一个值，成功

-- SQL语句
select first_value(salary) over(order by enroll_date range between unbounded preceding and '1 year'::interval following
	exclude current row),
	last_value(salary) over(order by enroll_date range between unbounded preceding and '1 year'::interval following
	exclude current row),
	salary, enroll_date from empsalary;

-- 预期结果：执行成功