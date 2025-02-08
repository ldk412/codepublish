-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例13: 测试布尔值在ANY和ALL表达式中的使用。预期结果：成功
--Step 1: 测试布尔值在ANY和ALL表达式中的行为
SELECT bool 't' = ANY (ARRAY[bool 't', bool 'f']) AS true;
SELECT bool 'f' = ALL (ARRAY[bool 'f', bool 'f']) AS true;
SELECT bool 't' = ALL (ARRAY[bool 't', bool 'f']) AS false;



