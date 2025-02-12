-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试字符串转义行为，失败
SET escape_string_warning = off;
SET standard_conforming_strings = on;
SELECT 'a\bcd' AS f1, 'a\b\'cd' AS f2, 'a\b\'\'cd' AS f3, 'abcd\' AS f4, 'ab\'cd' AS f5, '\\' AS f6;
-- 预期结果：
-- ERROR: syntax error at or near "' AS f2, '"
