-- @testpoint: Regress, Function, Create_Aggregate:无最终函数的聚合函数
-- @owner: zhangwenlin
-- 创建测试数据,创建SCHEMA aggregate_test;
DROP SCHEMA IF EXISTS aggregate_test CASCADE;
CREATE SCHEMA aggregate_test;
-- 设置搜索路径
SET search_path = aggregate_test;
-- 创建无最终函数的聚合函数（成功）
CREATE AGGREGATE newsum (
   sfunc1 = int4pl, basetype = int4, stype1 = int4,
   initcond1 = '0'
);


-- 清理测试环境
DROP SCHEMA aggregate_test CASCADE;