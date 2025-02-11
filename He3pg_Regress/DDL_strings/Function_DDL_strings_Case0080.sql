-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 LIKE 操作符，成功
SELECT 'hawkeye' LIKE 'H%' AS "false";
-- 预期结果：
-- false