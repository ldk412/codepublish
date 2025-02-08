-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例138：最后一个值，成功

-- SQL语句
select last_value(salary) over(order by enroll_date groups between 1 following and 3 following
	exclude group),
	lag(salary) over(order by enroll_date groups between 1 following and 3 following exclude group),
	salary, enroll_date from empsalary;

-- 预期结果：执行成功