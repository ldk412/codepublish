-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例12: 测试布尔值在EXISTS表达式中的使用。预期结果：成功
--Step 1: 测试布尔值在EXISTS表达式中的行为
SELECT EXISTS (SELECT 1 WHERE bool 't') AS true;
SELECT EXISTS (SELECT 1 WHERE bool 'f') AS false;



