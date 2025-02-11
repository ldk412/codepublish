-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('Hello %s', 'World');
-- 预期结果：
-- format
-- -------------
--  Hello World
-- (1 row)