-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建聚合函数，预期成功
DROP AGGREGATE IF EXISTS myaggp05a(int);
CREATE AGGREGATE myaggp05a(BASETYPE = int, SFUNC = tfnp, STYPE = int[],
  FINALFUNC = ffp, INITCOND = '{}');