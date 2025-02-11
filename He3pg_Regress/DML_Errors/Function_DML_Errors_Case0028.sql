-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试 DROP AGGREGATE 语句缺少类型，预期失败：syntax error at end of input
DROP AGGREGATE newcnt1;