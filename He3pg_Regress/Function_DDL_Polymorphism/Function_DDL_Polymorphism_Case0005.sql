-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例5: 测试创建多态性聚合函数（带基类型）。预期结果：成功
--Step 1: 创建多态性聚合函数
CREATE AGGREGATE myaggp05a(BASETYPE = int, SFUNC = tfnp, STYPE = int[],
    FINALFUNC = ffp, INITCOND = '{}'
);
/


