-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 SUBSTRING 表达式，成功
SELECT SUBSTRING('1234567890' FROM 4 FOR 3) = '456' AS "456";
-- 预期结果：
-- true