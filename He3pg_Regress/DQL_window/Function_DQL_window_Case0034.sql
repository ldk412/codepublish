-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例33：空表，成功

-- SQL语句
SELECT count(*) OVER (PARTITION BY four) FROM (SELECT * FROM tenk1 WHERE FALSE)s;

-- 预期结果：执行成功