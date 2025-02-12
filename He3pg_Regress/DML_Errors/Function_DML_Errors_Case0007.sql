-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试 WHERE 条件中不存在的列，预期失败：column "nonesuch" does not exist
SELECT * FROM pg_database WHERE pg_database.datname = nonesuch;