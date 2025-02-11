-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试字符串拼接，成功
SELECT text 'text' || char(20) ' and characters' AS "Concat text to char";
-- 预期结果：
-- text and characters
