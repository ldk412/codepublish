-- @testpoint: Regress, Function, Create_Aggregate:零参数聚合函数,关注输入是否为 NULL 的聚合函数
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

-- 创建旧风格的零参数聚合函数（成功）
CREATE AGGREGATE oldcnt (
   sfunc = int8inc, basetype = 'ANY', stype = int8,
   initcond = '0'
);

-- 创建仅关注输入是否为 NULL 的聚合函数（成功）
CREATE AGGREGATE newcnt ("any") (
   sfunc = int8inc_any, stype = int8,
   initcond = '0'
);


-- 清理测试环境
DROP SCHEMA aggregate_test CASCADE;