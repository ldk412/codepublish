-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例5: 测试旧风格的零参数聚合函数。预期结果：成功
--Step 1: 创建一个旧风格的零参数聚合函数
DROP AGGREGATE IF EXISTS oldcnt(*);
CREATE AGGREGATE oldcnt (
   sfunc = int8inc, basetype = 'ANY', stype = int8,
   initcond = '0'
);



