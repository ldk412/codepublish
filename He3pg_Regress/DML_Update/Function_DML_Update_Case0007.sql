-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 错误的更新操作：同一列多次更新
UPDATE update_test SET (c,b) = ('car', a+b), b = a + 1 WHERE a = 10;

-- 预期错误：
-- ERROR:  multiple assignments to same column "b"