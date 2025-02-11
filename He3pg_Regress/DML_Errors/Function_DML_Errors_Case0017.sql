-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试重命名不存在的表的列，预期失败：relation "nonesuchrel" does not exist
ALTER TABLE nonesuchrel RENAME COLUMN nonesuchatt TO newnonesuchatt;