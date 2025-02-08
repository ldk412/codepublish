-- @testpoint: Regress, Function, Polymorphism
-- @owner: lijing3
-- 创建聚合函数，预期成功
-- 创建聚合函数，预期成功
DROP AGGREGATE IF EXISTS myaggp03a(*);
CREATE AGGREGATE myaggp03a(*) (SFUNC = stfp, STYPE = int4[],
    FINALFUNC = ffp, INITCOND = '{}');