-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例103：第一个值，成功

-- SQL语句
select first_value(salary) over(order by salary range between 1000 preceding and 1000 following),
	lead(salary) over(order by salary range between 1000 preceding and 1000 following),
	nth_value(salary, 1) over(order by salary range between 1000 preceding and 1000 following),
	salary from empsalary;

-- 预期结果：执行成功