-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例13: 测试聚合函数的并行选项。预期结果：成功
--Step 1: 创建一个支持并行的聚合函数
DROP AGGREGATE IF EXISTS newcnt(*);
CREATE AGGREGATE newcnt (*) (
   sfunc = int8inc, stype = int8,
   initcond = '0', parallel = safe
);



