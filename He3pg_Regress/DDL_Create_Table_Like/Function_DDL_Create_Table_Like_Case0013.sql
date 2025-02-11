-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 验证索引继承的结果，预期成功
-- 预期失败：duplicate key value violates unique constraint "inhg_pkey"
DROP TABLE inhg;