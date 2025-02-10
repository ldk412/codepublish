-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例31: 测试多态性聚合函数的类型解析。预期结果：成功
--Step 1: 创建多态性聚合函数
CREATE FUNCTION first_el(anyarray) RETURNS anyelement AS
'SELECT $1[1]' LANGUAGE sql STRICT IMMUTABLE;

CREATE AGGREGATE first_el_agg_f8(float8) (
  SFUNC = array_append,
  STYPE = float8[],
  FINALFUNC = first_el
);
/
--Step 2: 测试聚合函数
SELECT first_el_agg_f8(x::float8) FROM generate_series(1,10) x;
SELECT first_el_agg_f8(x::float8) OVER (ORDER BY x) FROM generate_series(1,10) x;




