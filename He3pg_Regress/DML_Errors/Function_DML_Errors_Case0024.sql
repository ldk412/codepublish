-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试 CREATE AGGREGATE 语句缺少输入类型，预期失败：aggregate input type must be specified
CREATE AGGREGATE newcnt1 (sfunc = int4inc, stype = int4, initcond = '0');