-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 length 函数，成功
SELECT length('abcdef') AS "length_6";
-- 预期结果：
-- 6