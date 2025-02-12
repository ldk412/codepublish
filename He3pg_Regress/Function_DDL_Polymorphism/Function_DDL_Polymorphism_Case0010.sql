-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例10: 测试创建多态性聚合函数（带多态参数）。预期结果：成功
--Step 1: 创建多态性聚合函数
CREATE AGGREGATE myaggp10a(BASETYPE = int, SFUNC = tfp, STYPE = int[],
    FINALFUNC = ffp, INITCOND = '{}'
);
/


