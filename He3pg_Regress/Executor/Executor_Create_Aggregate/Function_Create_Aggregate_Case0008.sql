-- @testpoint: Regress, Function, Create_Aggregate
-- @owner: zhangwenlin
-- 创建测试数据,创建SCHEMA aggregate_test;
DROP SCHEMA IF EXISTS aggregate_test CASCADE;
CREATE SCHEMA aggregate_test;
-- 设置搜索路径
SET search_path = aggregate_test;
-- 创建变长参数聚合函数（成功）
CREATE FUNCTION least_accum(anyelement, variadic anyarray)
RETURNS anyelement LANGUAGE SQL AS
  'SELECT least($1, min($2[i])) FROM generate_subscripts($2,1) g(i)';

CREATE AGGREGATE least_agg(variadic items anyarray) (
  stype = anyelement, sfunc = least_accum
);


-- 清理测试环境
DROP SCHEMA aggregate_test CASCADE;