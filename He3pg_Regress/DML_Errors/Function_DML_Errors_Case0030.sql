-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试删除不存在类型的聚合函数，预期失败：aggregate newcnt(real) does not exist
DROP AGGREGATE newcnt (float4);