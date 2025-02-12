-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试字符串类型之间的转换，成功
SELECT CAST(name 'namefield' AS char(10)) AS "char(name)";
-- 预期结果：
-- namefield

