-- @testpoint: Regress, Function, Create_Aggregate:聚合函数添加注释
-- @owner: zhangwenlin
-- 创建测试数据,创建SCHEMA aggregate_test;
DROP SCHEMA IF EXISTS aggregate_test CASCADE;
CREATE SCHEMA aggregate_test;
-- 设置搜索路径
SET search_path = aggregate_test;

-- 创建零参数聚合函数（成功）
CREATE AGGREGATE newcnt (*) (
    sfunc = int8inc, stype = int8,
    initcond = '0', parallel = safe
    );

-- 创建仅关注输入是否为 NULL 的聚合函数（成功）
CREATE AGGREGATE newcnt ("any") (
    sfunc = int8inc_any, stype = int8,
    initcond = '0'
    );

-- 为不存在的聚合函数添加注释（失败）
-- COMMENT ON AGGREGATE nosuchagg (*) IS 'should fail';

-- 为聚合函数添加注释（成功）
COMMENT ON AGGREGATE newcnt (*) IS 'an agg(*) comment';

-- 为聚合函数添加注释（成功）
COMMENT ON AGGREGATE newcnt ("any") IS 'an agg(any) comment';