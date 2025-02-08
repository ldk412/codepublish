-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例30：多个窗口函数，成功

-- SQL语句
SELECT sum(salary),
	row_number() OVER (ORDER BY depname),
	sum(sum(salary)) OVER (ORDER BY depname DESC)
FROM empsalary GROUP BY depname;

-- 预期结果：执行成功