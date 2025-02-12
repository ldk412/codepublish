-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 LIKE 操作符，成功
SELECT 'indio' LIKE '_ndio' AS "true";
-- 预期结果：
-- true
