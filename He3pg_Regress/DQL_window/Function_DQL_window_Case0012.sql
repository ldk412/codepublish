-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例11：累积聚合，成功

-- SQL语句
SELECT sum(four) OVER (PARTITION BY ten ORDER BY unique2) AS sum_1, ten, four FROM tenk1 WHERE unique2 < 10;

-- 预期结果：执行成功