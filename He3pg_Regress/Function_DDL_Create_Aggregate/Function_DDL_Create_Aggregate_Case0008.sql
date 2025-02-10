-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例8: 测试有序集合聚合函数。预期结果：成功
--Step 1: 创建一个有序集合聚合函数
CREATE TYPE aggtype AS (a integer, b integer, c text);

CREATE FUNCTION aggf_trans(aggtype[], integer, integer, text) RETURNS aggtype[]
AS 'SELECT array_append($1, ROW($2, $3, $4)::aggtype)'
LANGUAGE SQL STRICT IMMUTABLE;

CREATE AGGREGATE aggfstr(integer, integer, text) (
   sfunc = aggf_trans, stype = aggtype[],
   initcond = '{}'
);



