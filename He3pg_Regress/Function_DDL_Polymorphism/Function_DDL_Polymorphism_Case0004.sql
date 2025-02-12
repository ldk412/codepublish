-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例4: 测试创建多态性聚合函数（多态转换函数）。预期结果：失败
--Step 1: 尝试创建多态性聚合函数
CREATE AGGREGATE myaggp04a(*) (
    SFUNC = stfp, STYPE = anyarray,
    FINALFUNC = ffp, INITCOND = '{}'
);
/


