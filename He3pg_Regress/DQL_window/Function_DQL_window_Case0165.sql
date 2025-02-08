-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例164：第一个值，成功

-- SQL语句
select first_value(salary) over(order by enroll_date groups between 1 preceding and 1 following
	exclude ties),
	last_value(salary) over(order by enroll_date groups between 1 preceding and 1 following
	exclude ties),
	salary, enroll_date from empsalary;

-- 预期结果：执行成功