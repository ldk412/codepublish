-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建聚合函数，预期失败：tfnp(int[], anyelement) not matched by tfnp(int[], int)
DROP AGGREGATE IF EXISTS myaggp07a(anyelement);
CREATE AGGREGATE myaggp07a(BASETYPE = anyelement, SFUNC = tfnp, STYPE = int[],
  FINALFUNC = ffp, INITCOND = '{}');