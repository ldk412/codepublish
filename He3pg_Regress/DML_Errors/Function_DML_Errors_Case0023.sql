-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试 CREATE AGGREGATE 语句，函数类型不匹配，预期失败：function int2um(integer) does not exist
CREATE AGGREGATE newavg2 (sfunc = int4pl, basetype = int4, stype = int4, finalfunc = int2um, initcond = '0');