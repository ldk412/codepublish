-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例9: 测试变长参数聚合函数。预期结果：成功
--Step 1: 创建一个变长参数聚合函数
CREATE FUNCTION least_accum(anyelement, VARIADIC anyarray) RETURNS anyelement AS
'SELECT least($1, min($2[i])) FROM generate_subscripts($2, 1) g(i)'
LANGUAGE SQL;

CREATE AGGREGATE least_agg(VARIADIC items anyarray) (
  stype = anyelement, sfunc = least_accum
);



