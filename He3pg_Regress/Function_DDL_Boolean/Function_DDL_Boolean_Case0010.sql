-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例10: 测试布尔值在子查询中的使用。预期结果：成功
--Step 1: 测试布尔值在子查询中的行为
SELECT bool 't' WHERE EXISTS (SELECT 1 WHERE bool 'f');
SELECT bool 'f' WHERE EXISTS (SELECT 1 WHERE bool 't');


