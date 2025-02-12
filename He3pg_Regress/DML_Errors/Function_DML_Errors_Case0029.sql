-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试删除不存在的聚合函数，预期失败：aggregate nonesuch(integer) does not exist
DROP AGGREGATE nonesuch (int4);