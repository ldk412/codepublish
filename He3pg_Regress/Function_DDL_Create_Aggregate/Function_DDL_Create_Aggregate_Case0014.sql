-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例14: 测试聚合函数的错误处理。预期结果：失败
--Step 1: 创建一个聚合函数，指定错误的并行选项
-- CREATE AGGREGATE mysum (int) (
--     stype = int,
--     sfunc = int4pl,
--     parallel = pear
-- );



