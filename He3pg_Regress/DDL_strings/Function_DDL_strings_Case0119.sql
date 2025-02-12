-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 MD5 函数，成功
SELECT md5('abcdefghijklmnopqrstuvwxyz') = 'c3fcd3d76192e4007dfb496cca67e13b' AS "TRUE";
-- 预期结果：
-- true
