-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例11: 测试布尔值在IN和NOT IN表达式中的使用。预期结果：成功
--Step 1: 测试布尔值在IN和NOT IN表达式中的行为
SELECT bool 't' IN (bool 't', bool 'f') AS true;
SELECT bool 'f' IN (bool 't', bool 'f') AS true;
SELECT bool 't' NOT IN (bool 'f') AS true;
SELECT bool 'f' NOT IN (bool 't') AS true;


