-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建聚合函数，预期失败：tfnp(anyarray, int) not matched by tfnp(int[], int)
DROP AGGREGATE IF EXISTS myaggp13a(int);
CREATE AGGREGATE myaggp13a(BASETYPE = int, SFUNC = tfnp, STYPE = anyarray,
  FINALFUNC = ffp, INITCOND = '{}');