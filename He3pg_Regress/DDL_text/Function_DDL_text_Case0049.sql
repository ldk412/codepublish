-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('Hello %s %1$s %s', 'World', 'Hello again');
-- 预期结果：
-- format
-- -------------------------------
--  Hello World World Hello again
-- (1 row)