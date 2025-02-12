-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例7: 测试创建多态性聚合函数（错误类型匹配）。预期结果：失败
--Step 1: 尝试创建多态性聚合函数
CREATE AGGREGATE myaggp07a(BASETYPE = anyelement, SFUNC = tfnp, STYPE = int[],
    FINALFUNC = ffp, INITCOND = '{}'
);
/


