-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例3: 测试没有最终函数的聚合函数。预期结果：成功
--Step 1: 创建一个没有最终函数的聚合函数
CREATE AGGREGATE newsum (
   sfunc1 = int4pl, basetype = int4, stype1 = int4,
   initcond1 = '0'
);



