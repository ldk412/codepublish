-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3 
-- 创建聚合函数，预期成功
DROP AGGREGATE IF EXISTS myaggp09a(int);
CREATE AGGREGATE myaggp09a(BASETYPE = int, SFUNC = tf1p, STYPE = int[],
  FINALFUNC = ffp, INITCOND = '{}');