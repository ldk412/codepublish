-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 ILIKE 操作符，成功
SELECT 'Hawkeye' NOT ILIKE 'h%' AS "false";
-- 预期结果：
-- false