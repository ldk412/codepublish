-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建聚合函数，预期成功
DROP AGGREGATE IF EXISTS myaggp06a(INT);
CREATE AGGREGATE myaggp06a(BASETYPE = int, SFUNC = tf2p, STYPE = int[],
  FINALFUNC = ffp, INITCOND = '{}');