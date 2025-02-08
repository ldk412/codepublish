-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例202：第一个值，成功

-- SQL语句
select first_value(salary) over(order by enroll_date groups between 1 following and 3 following
	exclude current row),
	lead(salary) over(order by enroll_date groups between 1 following and 3 following exclude ties),
	nth_value(salary, 1) over(order by enroll_date groups between 1 following and 3 following
	exclude ties),
	salary, enroll_date from empsalary;

-- 预期结果：执行成功