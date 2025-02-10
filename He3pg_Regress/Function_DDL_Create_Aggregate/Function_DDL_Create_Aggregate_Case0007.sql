-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例7: 测试多参数聚合函数。预期结果：成功
--Step 1: 创建一个支持多参数的聚合函数
CREATE FUNCTION sum3(int8, int8, int8) RETURNS int8 AS
'SELECT $1 + $2 + $3' LANGUAGE SQL STRICT IMMUTABLE;

CREATE AGGREGATE sum2(int8, int8) (
   sfunc = sum3, stype = int8,
   initcond = '0'
);



