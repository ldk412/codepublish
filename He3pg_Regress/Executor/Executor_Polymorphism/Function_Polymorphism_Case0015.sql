-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3
-- 创建聚合函数，预期失败：stfnp(anyarray) not matched by stfnp(int[])
DROP AGGREGATE IF EXISTS myaggp02a(*);
CREATE AGGREGATE myaggp02a(*) (SFUNC = stfnp, STYPE = anyarray,
  FINALFUNC = ffp, INITCOND = '{}');
-- stfnp 的参数类型是 int[]，而不是 anyarray