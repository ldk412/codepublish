-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例11: 测试移动聚合函数选项。预期结果：成功
--Step 1: 创建一个移动聚合函数
CREATE AGGREGATE sumdouble (float8) (
    stype = float8,
    sfunc = float8pl,
    mstype = float8,
    msfunc = float8pl,
    minvfunc = float8mi
);



