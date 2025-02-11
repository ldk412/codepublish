-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试其他字符串函数，成功
SET bytea_output TO escape;
SELECT chr(65);
-- 预期结果：
-- A
