-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例6: 测试只关心输入是否为NULL的聚合函数。预期结果：成功
--Step 1: 创建一个只关心输入是否为NULL的聚合函数
CREATE AGGREGATE newcnt ("any") (
   sfunc = int8inc_any, stype = int8,
   initcond = '0'
);



