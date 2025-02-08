-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建聚合函数，预期失败：tfp(int[], anyelement) not matched by tfp(anyarray, anyelement)
DROP AGGREGATE IF EXISTS myaggp12a(anyelement);
CREATE AGGREGATE myaggp12a(BASETYPE = anyelement, SFUNC = tfp, STYPE = int[],
  FINALFUNC = ffp, INITCOND = '{}');