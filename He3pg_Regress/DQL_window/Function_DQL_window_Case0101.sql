-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例100：RANGE偏移量测试，成功

-- SQL语句
select sum(salary) over (order by enroll_date range between '1 year'::interval preceding and '1 year'::interval following
	exclude current row), salary, enroll_date from empsalary;

-- 预期结果：执行成功