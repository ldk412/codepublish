-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建聚合函数，预期失败：tfnp(anyarray, anyelement) not matched by tfnp(int[], int)
DROP AGGREGATE IF EXISTS myaggp15a(anyelement);
CREATE AGGREGATE myaggp15a(BASETYPE = anyelement, SFUNC = tfnp,
  STYPE = anyarray, FINALFUNC = ffp, INITCOND = '{}');