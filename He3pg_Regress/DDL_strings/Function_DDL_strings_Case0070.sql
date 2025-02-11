-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试正则表达式 SUBSTRING，成功
SELECT SUBSTRING(NULL FROM '(b|c)' FOR '#') IS NULL AS "True";
-- 预期结果：
-- true
