-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建聚合函数，预期失败：tf1p(int[], anyelement) not matched by tf1p(anyarray, int)
DROP AGGREGATE IF EXISTS myaggp11a(anyelement);
CREATE AGGREGATE myaggp11a(BASETYPE = anyelement, SFUNC = tf1p, STYPE = int[],
  FINALFUNC = ffp, INITCOND = '{}');