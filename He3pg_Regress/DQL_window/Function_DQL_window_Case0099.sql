-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例98：RANGE偏移量测试，成功

-- SQL语句
select sum(salary) over (order by enroll_date desc range between '1 year'::interval preceding and '1 year'::interval following),
	salary, enroll_date from empsalary;

-- 预期结果：执行成功