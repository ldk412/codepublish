-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试字符串拼接，成功
SELECT text 'text' || varchar ' and varchar' AS "Concat text to varchar";
-- 预期结果：
-- text and varchar