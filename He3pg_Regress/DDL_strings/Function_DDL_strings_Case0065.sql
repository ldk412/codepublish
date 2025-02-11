-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 TRIM 函数，成功
SELECT TRIM(TRAILING FROM '  bunch o blanks  ') = '  bunch o blanks' AS "  bunch o blanks";
-- 预期结果：
-- true
