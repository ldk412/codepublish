-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例13：排名，成功

-- SQL语句
SELECT rank() OVER (PARTITION BY four ORDER BY ten) AS rank_1, ten, four FROM tenk1 WHERE unique2 < 10;

-- 预期结果：执行成功