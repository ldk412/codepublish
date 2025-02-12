-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试 SELECT DISTINCT 语法错误，预期失败：syntax error at or near "from"
SELECT DISTINCT FROM pg_database;