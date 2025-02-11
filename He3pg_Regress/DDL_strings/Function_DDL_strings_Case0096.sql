-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 ILIKE 操作符，成功
SELECT 'hawkeye' NOT ILIKE 'H%Eye' AS "false";
-- 预期结果：
-- false
