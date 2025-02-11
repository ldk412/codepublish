-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 strpos 函数，成功
SELECT strpos('abcdef', 'xy') AS "pos_0";
-- 预期结果：
-- 0