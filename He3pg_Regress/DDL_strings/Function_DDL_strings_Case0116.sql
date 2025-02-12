-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 MD5 函数，成功
SELECT md5('a') = '0cc175b9c0f1b6a831c399e269772661' AS "TRUE";
-- 预期结果：
-- true