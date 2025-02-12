-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试正则表达式 SUBSTRING，成功
SELECT SUBSTRING('abcdefg' FROM 'a#"(b_d)#"%' FOR '#') AS "bcd";
-- 预期结果：
-- bcd