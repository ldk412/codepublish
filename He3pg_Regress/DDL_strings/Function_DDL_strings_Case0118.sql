-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 MD5 函数，成功
SELECT md5('message digest') = 'f96b697d7cb7938d525a2f31aaf161d0' AS "TRUE";
-- 预期结果：
-- true
