-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建聚合函数，预期成功
DROP AGGREGATE IF EXISTS myaggp08a(anyelement);
CREATE AGGREGATE myaggp08a(BASETYPE = anyelement, SFUNC = tf2p, STYPE = int[],
  FINALFUNC = ffp, INITCOND = '{}');