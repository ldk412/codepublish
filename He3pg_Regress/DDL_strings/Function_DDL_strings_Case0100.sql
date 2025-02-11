-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试字符串拼接，成功
SELECT char(20) 'characters' || ' and text' AS "Concat char to unknown type";
-- 预期结果：
-- characters and text
