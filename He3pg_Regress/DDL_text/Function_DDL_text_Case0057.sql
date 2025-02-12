-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('Hello', variadic NULL::int[]);
-- 预期结果：
-- format
-- --------
--  Hello
-- (1 row)