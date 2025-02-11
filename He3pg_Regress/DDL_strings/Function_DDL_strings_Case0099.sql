-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试字符串拼接，成功
SELECT text 'text' || ' and unknown' AS "Concat text to unknown type";
-- 预期结果：
-- text and unknown