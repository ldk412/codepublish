-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例4: 测试零参数聚合函数。预期结果：成功
--Step 1: 创建一个零参数聚合函数
DROP AGGREGATE IF EXISTS newcnt(*);
CREATE AGGREGATE newcnt (*) (
   sfunc = int8inc, stype = int8,
   initcond = '0', parallel = safe
);



