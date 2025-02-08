-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例31：相同窗口函数，成功

-- SQL语句
SELECT sum(salary) OVER w1, count(*) OVER w2
FROM empsalary WINDOW w1 AS (ORDER BY salary), w2 AS (ORDER BY salary);

-- 预期结果：执行成功