-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试重命名不存在的列，预期失败：column "nonesuchatt" does not exist
ALTER TABLE emp RENAME COLUMN nonesuchatt TO newnonesuchatt;