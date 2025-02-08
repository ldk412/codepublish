-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例32：子查询中的窗口函数，成功

-- SQL语句
SELECT lead(ten, (SELECT two FROM tenk1 WHERE s.unique2 = unique2)) OVER (PARTITION BY four ORDER BY ten)
FROM tenk1 s WHERE unique2 < 10;

-- 预期结果：执行成功