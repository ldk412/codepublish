-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例3: 测试创建多态性聚合函数（非多态转换函数）。预期结果：成功
--Step 1: 创建多态性聚合函数
CREATE AGGREGATE myaggp03a(*) (
    SFUNC = stfp, STYPE = int4[],
    FINALFUNC = ffp, INITCOND = '{}'
);
/


