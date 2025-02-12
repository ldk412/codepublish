-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 MD5 函数，成功
SELECT md5('abc') = '900150983cd24fb0d6963f7d28e17f72' AS "TRUE";
-- 预期结果：
-- true
