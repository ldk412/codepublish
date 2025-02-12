-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试删除不存在的表，预期失败：table "nonesuch" does not exist
DROP TABLE nonesuch;