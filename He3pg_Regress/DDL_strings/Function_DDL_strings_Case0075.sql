-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 regexp_replace 函数，成功
SELECT regexp_replace('AAA', '^|$', 'Z', 'g');
-- 预期结果：
-- ZAAAZ
