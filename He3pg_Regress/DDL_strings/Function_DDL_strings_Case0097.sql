-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 ILIKE 操作符，成功
SELECT 'Hawkeye' ILIKE 'h%' AS "true";
-- 预期结果：
-- true
