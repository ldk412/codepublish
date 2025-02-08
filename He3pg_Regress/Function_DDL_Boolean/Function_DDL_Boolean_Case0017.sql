-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例17: 测试布尔值在聚合函数中的使用。预期结果：成功
--Step 1: 测试布尔值在聚合函数中的行为
SELECT bool_and(bool 't'), bool_or(bool 'f') FROM (VALUES (bool 't'), (bool 'f')) AS t(b);



