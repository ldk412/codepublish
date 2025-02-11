-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 MD5 函数，成功
SELECT md5('') = 'd41d8cd98f00b204e9800998ecf8427e' AS "TRUE";
-- 预期结果：
-- true
