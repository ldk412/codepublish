-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试不存在的列，预期失败：column "nonesuch" does not exist
SELECT nonesuch FROM pg_database;