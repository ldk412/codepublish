-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例15: 测试布尔值在EXCEPT操作中的使用。预期结果：成功
--Step 1: 测试布尔值在EXCEPT操作中的行为
SELECT bool 't' EXCEPT SELECT bool 'f';


