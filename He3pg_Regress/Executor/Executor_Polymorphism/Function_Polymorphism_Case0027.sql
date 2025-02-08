-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建聚合函数，预期失败：tf2p(anyarray, int) not matched by tf2p(int[], anyelement)
DROP AGGREGATE IF EXISTS myaggp14a(int);
CREATE AGGREGATE myaggp14a(BASETYPE = int, SFUNC = tf2p, STYPE = anyarray,
  FINALFUNC = ffp, INITCOND = '{}');