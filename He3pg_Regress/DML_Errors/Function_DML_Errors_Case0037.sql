-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试删除不存在的类型的操作符，预期失败：type "nonesuch" does not exist
DROP OPERATOR = (nonesuch, int4);