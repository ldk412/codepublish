-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('%s, %s', variadic array[true, false]);
-- 预期结果：
-- format
-- --------
--  t, f
-- (1 row)