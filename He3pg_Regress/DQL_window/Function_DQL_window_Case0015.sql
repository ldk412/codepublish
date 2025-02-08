-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例14：密集排名，成功

-- SQL语句
SELECT dense_rank() OVER (PARTITION BY four ORDER BY ten), ten, four FROM tenk1 WHERE unique2 < 10;

-- 预期结果：执行成功