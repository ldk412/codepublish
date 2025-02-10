-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例19: 测试创建多态性聚合函数（错误类型匹配）。预期结果：失败
--Step 1: 尝试创建多态性聚合函数
CREATE AGGREGATE myaggp19a(BASETYPE = anyelement, SFUNC = tf1p,
    STYPE = anyarray, FINALFUNC = ffp, INITCOND = '{}'
);
/


