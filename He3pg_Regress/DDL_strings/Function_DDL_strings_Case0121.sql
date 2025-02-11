-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 MD5 函数，成功
SELECT md5('12345678901234567890123456789012345678901234567890123456789012345678901234567890') = '57edf4a22be3c955ac49da2e2107b67a' AS "TRUE";
-- 预期结果：
-- true