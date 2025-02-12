-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试 SELECT DISTINCT ON 中不存在的列，预期失败：column "foobar" does not exist
SELECT DISTINCT ON (foobar) * FROM pg_database;