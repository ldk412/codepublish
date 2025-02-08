-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例24：领先值偏移量和默认值，成功

-- SQL语句
SELECT lead(ten * 2, 1, -1) OVER (PARTITION BY four ORDER BY ten), ten, four FROM tenk1 WHERE unique2 < 10;

-- 预期结果：执行成功