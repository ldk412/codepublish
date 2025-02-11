-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('%s, %s', variadic array[1, 2]);
-- 预期结果：
-- format
-- --------
--  1, 2
-- (1 row)