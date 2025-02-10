-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例9: 测试创建多态性聚合函数（带多态参数）。预期结果：成功
--Step 1: 创建多态性聚合函数
CREATE AGGREGATE myaggp09a(BASETYPE = int, SFUNC = tf1p, STYPE = int[],
    FINALFUNC = ffp, INITCOND = '{}'
);
/


