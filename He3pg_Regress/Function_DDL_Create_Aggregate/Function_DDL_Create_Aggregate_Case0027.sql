-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例27: 测试聚合函数的默认值和非并行选项。预期结果：成功
--Step 1: 创建一个聚合函数，使用默认值和非并行选项
DROP AGGREGATE IF EXISTS default_sum(int4);
CREATE AGGREGATE default_sum (int4) (
   sfunc = int4pl, stype = int4, initcond = '0', parallel = restricted
);



