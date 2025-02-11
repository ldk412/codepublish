-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试字符串转义行为，失败
SET standard_conforming_strings = off;
SELECT 'a\\bcd' AS f1, 'a\\b\'cd' AS f2, 'a\\b\''cd' AS f3, 'abcd\\' AS f4, 'ab\\\'cd' AS f5, '\\\\' AS f6;
-- 预期结果：
-- ERROR: unterminated quoted string at or near "'a"
