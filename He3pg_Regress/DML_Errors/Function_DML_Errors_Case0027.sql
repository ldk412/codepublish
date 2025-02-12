-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试 DROP AGGREGATE 语句缺少聚合函数名，预期失败：syntax error at end of input
DROP AGGREGATE;