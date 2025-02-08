-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例12：行号，成功

-- SQL语句
SELECT row_number() OVER (ORDER BY unique2) FROM tenk1 WHERE unique2 < 10;

-- 预期结果：执行成功