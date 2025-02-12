-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 strpos 函数，成功
SELECT strpos('abcdef', 'cd') AS "pos_3";
-- 预期结果：
-- 3
