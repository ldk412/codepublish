-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 SUBSTRING 表达式，成功
SELECT SUBSTRING('1234567890' FROM 3) = '34567890' AS "34567890";
-- 预期结果：
-- true
