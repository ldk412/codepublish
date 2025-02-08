-- @testpoint: Regress, Function, Create_Aggregate:多参数聚合函数
-- @owner: zhangwenlin
-- 创建测试数据,创建SCHEMA aggregate_test;
DROP SCHEMA IF EXISTS aggregate_test CASCADE;
CREATE SCHEMA aggregate_test;
-- 设置搜索路径
SET search_path = aggregate_test;
-- 创建多参数聚合函数（成功）
CREATE FUNCTION sum3(int8,int8,int8) RETURNS int8 AS
'SELECT $1 + $2 + $3' LANGUAGE SQL STRICT IMMUTABLE;

CREATE AGGREGATE sum2(int8,int8) (
   sfunc = sum3, stype = int8,
   initcond = '0'
);


-- 清理测试环境
DROP SCHEMA aggregate_test CASCADE;