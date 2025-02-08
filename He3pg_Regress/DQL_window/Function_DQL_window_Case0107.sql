-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例106：最后一个值，成功

-- SQL语句
select last_value(salary) over(order by salary range between 1000 following and 3000 following
	exclude group),
	lag(salary) over(order by salary range between 1000 following and 3000 following exclude group),
	salary from empsalary;

-- 预期结果：执行成功