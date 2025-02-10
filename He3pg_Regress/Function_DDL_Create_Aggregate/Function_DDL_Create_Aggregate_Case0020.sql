-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例20: 测试聚合函数的最终函数修改选项。预期结果：成功
--Step 1: 创建一个聚合函数，指定最终函数修改选项
CREATE AGGREGATE myavg (numeric) (
    stype = internal,
    sfunc = numeric_avg_accum,
    finalfunc = numeric_avg,
    serialfunc = numeric_avg_serialize,
    deserialfunc = numeric_avg_deserialize,
    combinefunc = numeric_avg_combine,
    finalfunc_modify = shareable
);

