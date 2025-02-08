-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例9: 测试布尔值在CASE表达式中的使用。预期结果：成功
--Step 1: 测试布尔值在CASE表达式中的行为
SELECT CASE WHEN bool 't' THEN 'true' ELSE 'false' END AS true;
SELECT CASE WHEN bool 'f' THEN 'true' ELSE 'false' END AS false;
SELECT CASE WHEN NULL THEN 'true' ELSE 'false' END AS false;


