-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例12: 测试聚合函数的序列化和反序列化。预期结果：成功
--Step 1: 创建一个支持序列化和反序列化的聚合函数
CREATE AGGREGATE myavg (numeric) (
    stype = internal,
    sfunc = numeric_avg_accum,
    finalfunc = numeric_avg,
    serialfunc = numeric_avg_serialize,
    deserialfunc = numeric_avg_deserialize,
    combinefunc = numeric_avg_combine,
    finalfunc_modify = shareable
);



