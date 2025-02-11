-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试删除不存在的索引，预期失败：index "nonesuch" does not exist
DROP INDEX nonesuch;