-- @testpoint: Regress, Function, Create_Aggregate:创建聚合函数
-- @owner: zhangwenlin
-- 创建测试数据: 创建SCHEMA aggregate_test;
DROP SCHEMA IF EXISTS aggregate_test CASCADE;
CREATE SCHEMA aggregate_test;
-- 设置搜索路径
SET search_path = aggregate_test;

-- 创建聚合函数（成功）
CREATE AGGREGATE newavg (
   sfunc = int4_avg_accum, basetype = int4, stype = _int8,
   finalfunc = int8_avg,
   initcond1 = '{0,0}'
);
-- 清理测试环境
DROP SCHEMA aggregate_test CASCADE;

-- 清理测试环境