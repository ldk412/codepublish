-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例20: 测试创建多态性聚合函数（成功）。预期结果：成功
--Step 1: 创建多态性聚合函数
CREATE AGGREGATE myaggp20a(BASETYPE = anyelement, SFUNC = tfp,
    STYPE = anyarray, FINALFUNC = ffp, INITCOND = '{}'
);
/


