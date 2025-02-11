-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('Hello %s %s, %2$s %2$s', 'World', 'Hello again');
-- 预期结果：
-- format
-- --------------------------------------------------
--  Hello World Hello again, Hello again Hello again
-- (1 row)