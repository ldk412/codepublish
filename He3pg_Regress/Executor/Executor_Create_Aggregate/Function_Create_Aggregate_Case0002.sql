-- @testpoint: Regress, Function, Create_Aggregate:聚合函数添加注释
-- @owner: zhangwenlin
-- 创建测试数据,创建SCHEMA aggregate_test;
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

-- 为不存在的聚合函数添加注释（失败）
-- COMMENT ON AGGREGATE newavg_wrong (int4) IS 'an agg comment';

-- 为聚合函数添加注释（成功）
COMMENT ON AGGREGATE newavg (int4) IS 'an agg comment';

-- 将聚合函数的注释设置为 NULL（成功）
COMMENT ON AGGREGATE newavg (int4) IS NULL;
-- 清理测试环境
DROP SCHEMA aggregate_test CASCADE;