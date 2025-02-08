-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例25：第一个值，成功

-- SQL语句
SELECT first_value(ten) OVER (PARTITION BY four ORDER BY ten), ten, four FROM tenk1 WHERE unique2 < 10;

-- 预期结果：执行成功