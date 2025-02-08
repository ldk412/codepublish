-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例16: 测试布尔值在窗口函数中的使用。预期结果：成功
--Step 1: 测试布尔值在窗口函数中的行为
SELECT bool 't', row_number() OVER (ORDER BY bool 't') FROM (VALUES (bool 't'), (bool 'f')) AS t(b);


