-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 LIKE 操作符，成功
SELECT 'hawkeye' LIKE 'h%eye' AS "true";
-- 预期结果：
-- true
