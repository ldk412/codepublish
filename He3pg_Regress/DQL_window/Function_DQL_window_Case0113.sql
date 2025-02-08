-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例112：RANGE偏移量测试，失败

-- SQL语句
-- 预期结果：执行失败，RANGE偏移量需要一个ORDER BY列
select sum(salary) over (range between '1 year'::interval preceding and '2 years'::interval following
	exclude ties), salary, enroll_date from empsalary;