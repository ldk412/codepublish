-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('%2$s, %1$s', variadic array[1, 2]);
-- 预期结果：
-- format
-- --------
--  2, 1
-- (1 row)