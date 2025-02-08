-- @testpoint: Regress, Function, Create_Aggregate
-- @owner: zhangwenlin
-- 创建测试数据,创建SCHEMA aggregate_test;
DROP SCHEMA IF EXISTS aggregate_test CASCADE;
CREATE SCHEMA aggregate_test;
-- 设置搜索路径
SET search_path = aggregate_test;

-- 创建多参数聚合函数（严格模式）（成功）
CREATE TYPE aggtype AS (a integer, b integer, c text);

CREATE FUNCTION aggf_trans(aggtype[],integer,integer,text) RETURNS aggtype[]
AS 'SELECT array_append($1,ROW($2,$3,$4)::aggtype)'
LANGUAGE SQL STRICT IMMUTABLE;

CREATE AGGREGATE aggfstr(integer,integer,text) (
   sfunc = aggf_trans, stype = aggtype[],
   initcond = '{}'
);

-- 创建多参数聚合函数（非严格模式）（成功）
CREATE FUNCTION aggfns_trans(aggtype[],integer,integer,text) RETURNS aggtype[]
AS 'SELECT array_append($1,ROW($2,$3,$4)::aggtype)'
LANGUAGE SQL IMMUTABLE;

CREATE AGGREGATE aggfns(integer,integer,text) (
   sfunc = aggfns_trans, stype = aggtype[], sspace = 10000,
   initcond = '{}'
);
-- 清理测试环境
DROP SCHEMA aggregate_test CASCADE;