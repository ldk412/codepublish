-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3
-- 创建聚合函数，预期失败：我们无法解析 S
DROP AGGREGATE IF EXISTS myaggp04a(*);
CREATE AGGREGATE myaggp04a(*) (SFUNC = stfp, STYPE = anyarray,
  FINALFUNC = ffp, INITCOND = '{}');