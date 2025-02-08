-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例16：累积分布，成功

-- SQL语句
SELECT cume_dist() OVER (PARTITION BY four ORDER BY ten), ten, four FROM tenk1 WHERE unique2 < 10;

-- 预期结果：执行成功