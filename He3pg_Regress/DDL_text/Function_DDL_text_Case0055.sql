-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('%2$s, %1$s', variadic array['first', 'second']);
-- 预期结果：
-- format
-- ---------------
--  second, first
-- (1 row)