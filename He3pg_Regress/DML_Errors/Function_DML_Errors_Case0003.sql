-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试不存在的表，预期失败：relation "nonesuch" does not exist
SELECT * FROM nonesuch;