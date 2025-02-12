-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试重命名不存在的表，预期失败：relation "nonesuch" does not exist
ALTER TABLE nonesuch RENAME TO newnonesuch;