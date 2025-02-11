-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 测试 LIKE 不存在的表，预期失败：relation "nonexistent" does not exist
CREATE TABLE foo (LIKE nonexistent);