-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例14: 测试布尔值在UNION和INTERSECT操作中的使用。预期结果：成功
--Step 1: 测试布尔值在UNION操作中的行为
SELECT bool 't' UNION SELECT bool 'f';
--Step 2: 测试布尔值在INTERSECT操作中的行为
SELECT bool 't' INTERSECT SELECT bool 't';



